PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS organizations (
    -- organization_id: Stable identifier for each customer, lab, or benchmark publisher.
    organization_id TEXT PRIMARY KEY,
    -- slug: URL-safe handle used in routes and exports.
    slug TEXT NOT NULL UNIQUE,
    -- name: Human-readable organization name shown in dashboards.
    name TEXT NOT NULL,
    -- organization_type: Business category for tenancy and pricing rules.
    organization_type TEXT NOT NULL CHECK (organization_type IN ('vendor', 'customer', 'research-lab', 'internal')),
    -- headquarters_region: Primary geography used for rollups and compliance hints.
    headquarters_region TEXT NOT NULL,
    -- website_url: Marketing or documentation URL for the organization.
    website_url TEXT,
    -- billing_tier: Commercial tier attached to the tenant.
    billing_tier TEXT NOT NULL DEFAULT 'growth',
    -- created_at: Timestamp when the organization record was first created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the organization record was last updated.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker used when the tenant is deactivated.
    deleted_at TEXT,
    -- version: Monotonic version counter for optimistic concurrency.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS users (
    -- user_id: Stable identifier for a person operating inside the platform.
    user_id TEXT PRIMARY KEY,
    -- organization_id: Owning tenant for the user profile.
    organization_id TEXT NOT NULL REFERENCES organizations(organization_id),
    -- email: Unique login and notification address for the user.
    email TEXT NOT NULL UNIQUE,
    -- full_name: Display name used across dashboards and audit trails.
    full_name TEXT NOT NULL,
    -- role_label: Primary job function used in UI permissions hints.
    role_label TEXT NOT NULL,
    -- avatar_url: Optional user avatar shown in collaboration surfaces.
    avatar_url TEXT,
    -- last_active_at: Most recent user activity timestamp.
    last_active_at TEXT,
    -- created_at: Timestamp when the user account was provisioned.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the user profile was last updated.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for suspended accounts.
    deleted_at TEXT,
    -- version: Monotonic version counter for profile edits.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS workspaces (
    -- workspace_id: Stable identifier for an environment-specific benchmarking workspace.
    workspace_id TEXT PRIMARY KEY,
    -- organization_id: Tenant that owns the workspace.
    organization_id TEXT NOT NULL REFERENCES organizations(organization_id),
    -- owner_user_id: User responsible for defaults and workspace governance.
    owner_user_id TEXT NOT NULL REFERENCES users(user_id),
    -- slug: URL-safe workspace handle.
    slug TEXT NOT NULL UNIQUE,
    -- name: Human-readable workspace name.
    name TEXT NOT NULL,
    -- default_currency: Currency used in cost displays and rollups.
    default_currency TEXT NOT NULL DEFAULT 'USD',
    -- visibility: Sharing scope for workspace browsing surfaces.
    visibility TEXT NOT NULL DEFAULT 'private' CHECK (visibility IN ('private', 'team', 'organization')),
    -- created_at: Timestamp when the workspace was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when workspace metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for archived workspaces.
    deleted_at TEXT,
    -- version: Monotonic version counter for workspace changes.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS workspace_members (
    -- workspace_member_id: Stable identifier for a membership row.
    workspace_member_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that granted the membership.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- user_id: User receiving access to the workspace.
    user_id TEXT NOT NULL REFERENCES users(user_id),
    -- membership_role: Effective role inside the workspace.
    membership_role TEXT NOT NULL CHECK (membership_role IN ('owner', 'editor', 'analyst', 'viewer')),
    -- joined_at: Timestamp when the user accepted the invitation.
    joined_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- notification_pref: Alert delivery intensity for this membership.
    notification_pref TEXT NOT NULL DEFAULT 'important-only',
    -- created_at: Timestamp when the membership row was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the membership row was last updated.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (workspace_id, user_id)
);

CREATE TABLE IF NOT EXISTS dashboards (
    -- dashboard_id: Stable identifier for a dashboard surface.
    dashboard_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the dashboard.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- created_by_user_id: User who authored the dashboard layout.
    created_by_user_id TEXT NOT NULL REFERENCES users(user_id),
    -- name: Human-readable title for the dashboard.
    name TEXT NOT NULL,
    -- layout_mode: Visual layout preset used by the UI renderer.
    layout_mode TEXT NOT NULL DEFAULT 'scoreboard',
    -- audience_label: Persona or team the dashboard is optimized for.
    audience_label TEXT NOT NULL,
    -- refresh_interval_minutes: Suggested data refresh cadence.
    refresh_interval_minutes INTEGER NOT NULL DEFAULT 15,
    -- created_at: Timestamp when the dashboard was first created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the dashboard layout last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- archived_at: Archive timestamp for dashboards no longer in active use.
    archived_at TEXT,
    -- version: Monotonic version counter for dashboard edits.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS saved_views (
    -- saved_view_id: Stable identifier for a reusable filtered query state.
    saved_view_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the saved view.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- owner_user_id: User who created and maintains the view.
    owner_user_id TEXT NOT NULL REFERENCES users(user_id),
    -- name: Human-readable label for the saved view.
    name TEXT NOT NULL,
    -- entity_scope: Primary collection that the filters apply to.
    entity_scope TEXT NOT NULL,
    -- filter_json: Serialized filter definition consumed by the UI.
    filter_json TEXT NOT NULL,
    -- sort_json: Serialized sorting definition for the collection.
    sort_json TEXT NOT NULL,
    -- is_default: Indicates that this is the landing filter for the workspace.
    is_default INTEGER NOT NULL DEFAULT 0 CHECK (is_default IN (0, 1)),
    -- created_at: Timestamp when the view was first saved.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the saved view was last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS dashboard_widgets (
    -- dashboard_widget_id: Stable identifier for a dashboard tile.
    dashboard_widget_id TEXT PRIMARY KEY,
    -- dashboard_id: Dashboard that contains the widget.
    dashboard_id TEXT NOT NULL REFERENCES dashboards(dashboard_id),
    -- saved_view_id: Optional saved view driving this widget's scope.
    saved_view_id TEXT REFERENCES saved_views(saved_view_id),
    -- widget_type: Renderer type used in the dashboard grid.
    widget_type TEXT NOT NULL,
    -- title: Human-readable widget label.
    title TEXT NOT NULL,
    -- metric_source: Backing view or metric key powering the widget.
    metric_source TEXT NOT NULL,
    -- position_x: Horizontal grid position for the widget.
    position_x INTEGER NOT NULL DEFAULT 0,
    -- position_y: Vertical grid position for the widget.
    position_y INTEGER NOT NULL DEFAULT 0,
    -- width_units: Width of the widget in grid columns.
    width_units INTEGER NOT NULL DEFAULT 4,
    -- height_units: Height of the widget in grid rows.
    height_units INTEGER NOT NULL DEFAULT 3,
    -- config_json: Serialized presentation settings for the widget renderer.
    config_json TEXT NOT NULL DEFAULT '{}',
    -- created_at: Timestamp when the widget was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the widget config last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS alerts (
    -- alert_id: Stable identifier for an alert definition.
    alert_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the alert.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- dashboard_id: Dashboard context where the alert is surfaced.
    dashboard_id TEXT REFERENCES dashboards(dashboard_id),
    -- metric_scope: Metric or rollup monitored by the alert.
    metric_scope TEXT NOT NULL,
    -- condition_operator: Comparison operator used in the threshold rule.
    condition_operator TEXT NOT NULL CHECK (condition_operator IN ('>', '>=', '<', '<=', '=', 'between')),
    -- threshold_value: Numeric threshold or compact threshold payload.
    threshold_value TEXT NOT NULL,
    -- severity: Urgency level applied to notifications and UI treatment.
    severity TEXT NOT NULL CHECK (severity IN ('info', 'warning', 'critical')),
    -- delivery_channel: Default delivery path for alert notifications.
    delivery_channel TEXT NOT NULL CHECK (delivery_channel IN ('email', 'slack', 'webhook', 'in-app')),
    -- is_enabled: Boolean toggle for temporarily muting the alert.
    is_enabled INTEGER NOT NULL DEFAULT 1 CHECK (is_enabled IN (0, 1)),
    -- created_at: Timestamp when the alert was first created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the alert definition last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- triggered_at: Most recent time the alert condition fired.
    triggered_at TEXT
);

CREATE TABLE IF NOT EXISTS audit_log (
    -- audit_log_id: Stable identifier for a mutation audit event.
    audit_log_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace affected by the mutation.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- actor_user_id: User who triggered the mutation.
    actor_user_id TEXT NOT NULL REFERENCES users(user_id),
    -- entity_type: Table or aggregate name that changed.
    entity_type TEXT NOT NULL,
    -- entity_id: Identifier of the changed entity record.
    entity_id TEXT NOT NULL,
    -- action_name: Mutation verb recorded for auditing.
    action_name TEXT NOT NULL,
    -- action_payload: Compact JSON delta or summary payload.
    action_payload TEXT NOT NULL,
    -- ip_address: Client IP or internal origin marker.
    ip_address TEXT,
    -- created_at: Timestamp when the mutation occurred.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_users_org ON users(organization_id);
CREATE INDEX IF NOT EXISTS idx_workspaces_org ON workspaces(organization_id);
CREATE INDEX IF NOT EXISTS idx_workspace_members_workspace ON workspace_members(workspace_id);
CREATE INDEX IF NOT EXISTS idx_dashboards_workspace ON dashboards(workspace_id);
CREATE INDEX IF NOT EXISTS idx_saved_views_workspace ON saved_views(workspace_id);
CREATE INDEX IF NOT EXISTS idx_dashboard_widgets_dashboard ON dashboard_widgets(dashboard_id);
CREATE INDEX IF NOT EXISTS idx_alerts_workspace ON alerts(workspace_id);
CREATE INDEX IF NOT EXISTS idx_audit_log_workspace_created ON audit_log(workspace_id, created_at DESC);
