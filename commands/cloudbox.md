# /cloudbox - CloudBox Project Integration Command

**Command**: `/cloudbox [operation] [flags]`
**Category**: Development & Deployment
**Purpose**: CloudBox SDK integration, validation, and project setup
**Wave-enabled**: true
**Performance-profile**: standard

## Overview

The `/cloudbox` command provides comprehensive CloudBox integration capabilities using the @ekoppen/cloudbox-sdk. It handles project setup, validation, migration, and optimization for CloudBox deployments.

## Command Structure

```yaml
---
command: "/cloudbox"
category: "Development & Deployment"
purpose: "CloudBox SDK integration and project setup"
wave-enabled: true
performance-profile: "standard"
---
```

## Operations

### `/cloudbox setup [flags]`
Initialize or convert a project for CloudBox deployment.

**Actions**:
- Install @ekoppen/cloudbox-sdk if not present
- Create CloudBox configuration files
- Setup environment variables
- Configure Docker integration if applicable
- Initialize CloudBox services (Auth, Database, Storage)

**Flags**:
- `--framework <name>`: Specify framework (react, vue, next, etc.)
- `--port <number>`: Custom port configuration
- `--docker`: Include Docker setup
- `--minimal`: Minimal setup without optional features

### `/cloudbox validate [flags]`
Validate CloudBox configuration and connectivity.

**Actions**:
- Check SDK installation and version
- Verify environment variables
- Test CloudBox API connectivity
- Validate project configuration
- Check bucket and database setup
- Verify authentication configuration

**Flags**:
- `--fix`: Attempt to fix detected issues
- `--verbose`: Detailed validation output
- `--env <name>`: Target environment (dev, staging, prod)

### `/cloudbox migrate [source] [flags]`
Migrate existing backend to CloudBox.

**Actions**:
- Analyze current backend structure
- Map data models to CloudBox schema
- Generate migration scripts
- Setup CloudBox collections and buckets
- Migrate authentication if applicable

**Flags**:
- `--from <backend>`: Source backend type (firebase, supabase, custom)
- `--dry-run`: Preview migration without execution
- `--data`: Include data migration
- `--preserve-ids`: Maintain existing IDs

### `/cloudbox optimize [flags]`
Optimize CloudBox integration and performance.

**Actions**:
- Analyze CloudBox usage patterns
- Optimize API calls and caching
- Configure efficient data fetching
- Setup proper error handling
- Implement retry strategies

**Flags**:
- `--cache`: Optimize caching strategies
- `--bundle`: Optimize SDK bundle size
- `--queries`: Optimize database queries

### `/cloudbox deploy [flags]`
Deploy project with CloudBox integration.

**Actions**:
- Build production assets
- Validate CloudBox configuration
- Setup deployment environment
- Deploy to CloudBox-compatible hosting
- Verify deployment health

**Flags**:
- `--env <name>`: Target environment
- `--skip-build`: Skip build step
- `--check-only`: Validation without deployment

## Auto-Persona Activation

- **Backend**: API integration, service setup
- **Architect**: System design, migration planning
- **DevOps**: Deployment, Docker configuration
- **Security**: Authentication setup, API security

## MCP Integration

- **Context7**: CloudBox SDK documentation and patterns
- **Sequential**: Migration analysis and planning
- **Magic**: UI component generation for CloudBox features

## Tool Orchestration

Primary tools: [Read, Write, Edit, MultiEdit, Bash, Grep, TodoWrite]

## Common Workflows

### New Project Setup
```bash
/cloudbox setup --framework react --docker
```

### Backend Migration
```bash
/cloudbox migrate --from firebase --dry-run
/cloudbox migrate --from firebase --data
```

### Pre-deployment Validation
```bash
/cloudbox validate --env production --fix
/cloudbox optimize --cache --bundle
/cloudbox deploy --env production
```

## Environment Variables

Required CloudBox environment variables:
- `VITE_CLOUDBOX_PROJECT_ID`: Numeric or UUID project identifier
- `VITE_CLOUDBOX_API_KEY`: API authentication key
- `VITE_CLOUDBOX_ENDPOINT`: CloudBox API endpoint
- `VITE_CLOUDBOX_PUBLIC_STORAGE_URL`: Public storage URL (optional)

## CloudBox SDK Features

### Core Services
- **Auth**: JWT-based authentication with user management
- **Database**: Document-based storage with collections
- **Storage**: File storage with bucket organization
- **Functions**: Serverless functions for custom logic
- **Realtime**: WebSocket-based real-time updates

### SDK Methods
```typescript
// Authentication
cloudbox.auth.login(email, password)
cloudbox.auth.register(email, password)
cloudbox.auth.logout()

// Database
cloudbox.db.collection('name').create(data)
cloudbox.db.collection('name').find(query)
cloudbox.db.collection('name').update(id, data)
cloudbox.db.collection('name').delete(id)

// Storage
cloudbox.storage.bucket('name').upload(file)
cloudbox.storage.bucket('name').download(path)
cloudbox.storage.bucket('name').delete(path)
cloudbox.storage.bucket('name').list()

// Functions
cloudbox.functions.invoke('name', params)
```

## Error Handling

Common issues and solutions:
- **SDK not found**: Run `npm install @ekoppen/cloudbox-sdk`
- **Invalid project ID**: Use numeric ID or UUID, not project name
- **API connection failed**: Verify endpoint and API key
- **Bucket not found**: Create buckets in CloudBox dashboard
- **Auth failed**: Check JWT token and permissions

## Performance Considerations

- Use React Query or similar for API state management
- Implement proper caching strategies
- Batch API calls when possible
- Use CloudBox's built-in optimization features
- Configure appropriate bucket permissions

## Security Best Practices

- Store API keys in environment variables
- Use CloudBox's built-in authentication
- Configure proper CORS settings
- Implement rate limiting
- Validate all user inputs
- Use secure file upload validation

## Integration Patterns

### React + CloudBox
```typescript
// Initialize CloudBox client
import { CloudBox } from '@ekoppen/cloudbox-sdk';

const cloudbox = new CloudBox({
  projectId: import.meta.env.VITE_CLOUDBOX_PROJECT_ID,
  apiKey: import.meta.env.VITE_CLOUDBOX_API_KEY,
  endpoint: import.meta.env.VITE_CLOUDBOX_ENDPOINT
});

// Use with React Query
const { data, isLoading } = useQuery({
  queryKey: ['items'],
  queryFn: () => cloudbox.db.collection('items').find()
});
```

### Docker Integration
```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "run", "preview"]
```

## Wave Mode Operations

For large-scale CloudBox migrations or comprehensive setups:
```bash
/cloudbox migrate --from firebase --wave-mode --systematic
```

This enables:
1. **Analysis Wave**: Current backend assessment
2. **Planning Wave**: Migration strategy development
3. **Implementation Wave**: Incremental migration execution
4. **Validation Wave**: Comprehensive testing and verification
5. **Optimization Wave**: Performance tuning and finalization