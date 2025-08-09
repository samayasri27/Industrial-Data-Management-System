# Production Pulse 🏭

> **Industrial Production Data Management System**  
> A comprehensive web application for distillery and sugar manufacturing operations with real-time monitoring, automated calculations, and intelligent data management.

## 🎯 Project Overview

Production Pulse is a sophisticated industrial data management system designed specifically for distillery operations. It streamlines production monitoring, automates complex calculations, and provides comprehensive reporting capabilities for manufacturing facilities.

### 🌟 Key Highlights

- **Real-time Production Monitoring** with intelligent form validation
- **Automated Industrial Calculations** for fermenter operations, molasses management, and material balance
- **Smart Data Continuity** with plant off-day handling and previous day copying
- **Comprehensive Reporting** with PDF export and historical analysis
- **Mobile-Responsive Design** optimized for field operations
- **Enterprise-Grade Security** with user authentication and data protection

## 🛠 Technical Stack

### **Frontend Architecture**
- **React 18** with TypeScript for type-safe development
- **Vite** for lightning-fast development and optimized builds
- **Tailwind CSS** + **shadcn/ui** for modern, accessible UI components
- **React Hook Form** + **Zod** for robust form validation
- **TanStack Query** for efficient server state management

### **Backend & Database**
- **Supabase** (PostgreSQL) with real-time subscriptions
- **Row Level Security (RLS)** for data isolation
- **Custom SQL functions** for complex industrial calculations

### **Key Libraries**
- **jsPDF** for comprehensive report generation
- **date-fns** for date manipulation and formatting
- **Lucide React** for consistent iconography
- **React Router** for client-side navigation

## 🏭 Core Features

### 📊 **Production Data Management**
- **Multi-section Forms**: Position levels, fermenter readings, molasses tanks
- **Auto-calculations**: Yield, wash distillation, material balance
- **Data Validation**: Real-time input validation with error prevention
- **Historical Tracking**: YTD production, monthly summaries, stock levels

### 🔬 **Industrial Calculations**
- **Molasses Tank Calculations**: Volume calculations with specific multipliers
- **Fermenter Analytics**: Complex multi-fermenter calculations with historical data
- **Lagoon & Slop Processing**: Automated difference calculations
- **Sugar Factory Balance**: Configurable base values with automatic tracking

### 💾 **Smart Data Features**
- **Plant Off Day Handling**: Maintains calculation continuity during shutdowns
- **Copy Previous Day**: Intelligent data copying with zero production values
- **Backup Protection**: Confirmation dialogs for data overwrites
- **Archive System**: Soft delete functionality for data management

### 📈 **Reporting & Analytics**
- **PDF Export**: Professional reports with form layouts and summaries
- **Real-time Dashboard**: Production metrics and trend analysis
- **Historical Data**: Comprehensive data visualization and analysis
- **Mobile Optimization**: Field-ready interface for production teams

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- Supabase account (free tier available)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/production-pulse.git
cd production-pulse

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env.local
# Add your Supabase credentials to .env.local

# Start development server
npm run dev
```

### Database Setup

1. Create a new Supabase project
2. Run the provided SQL migrations in order:
   ```sql
   -- 1. Initial schema
   -- 2. plant_off_migration.sql
   -- 3. molasses_tank_calculations.sql
   -- 4. archive_migration.sql
   ```
3. Configure Row Level Security policies

### Environment Variables

```env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

## 📖 Usage Examples

### Daily Production Entry
```typescript
// Automated yield calculation
const yield = (ena + is + ethValue) / (bhMol + chMol + syMol);

// Wash distillation percentage
const washDist = ((ena + is + ethValue) / alcohol) * 100;
```

### Plant Off Day Management
```typescript
// Maintains calculation continuity
const plantOffEntry = {
  ...previousDayData,
  date: selectedDate,
  plant_off: true,
  production: { ena: 0, is: 0, eth: 0 }, // Zero production
  materialBalance: { received: 0, consumed: 0 } // No activity
};
```

## 🏗 Project Architecture

```
src/
├── components/
│   ├── forms/              # Form components
│   ├── production/         # Production-specific components
│   └── ui/                 # Reusable UI components
├── hooks/                  # Custom React hooks
├── lib/                    # Utility functions
├── pages/                  # Route components
├── types/                  # TypeScript definitions
└── integrations/           # External services
```

## 🧮 Advanced Calculations

The system implements sophisticated industrial calculations:

- **Molasses Tank Volumes**: `Volume = Reading × 3.142 × 1.40`
- **Fermenter Results**: `|Today - Previous| × 1.4 × 2600`
- **Lagoon Processing**: `|Slop Diff - Return Diff| × 1.23`
- **Material Balance**: `Closing = Opening + Received - Consumed`

For detailed calculation documentation, see [CALCULATIONS.md](./CALCULATIONS.md).

## 🔒 Security & Performance

- **Authentication**: Secure user management with Supabase Auth
- **Data Protection**: Row Level Security and input validation
- **Performance**: Optimized with React Query caching and debounced calculations
- **Mobile Ready**: Responsive design with touch-friendly interfaces

## 🚀 Deployment

### Production Build
```bash
npm run build
# Deploy the dist/ folder to your hosting platform
```

### Recommended Platforms
- **Vercel** (recommended for React apps)
- **Netlify** (with form handling)
- **AWS S3 + CloudFront**

## 🤝 Development Highlights

This project showcases enterprise-level React development with:
- **TypeScript** for type safety and better developer experience
- **Modern React patterns** (hooks, context, custom hooks)
- **Performance optimization** techniques and best practices
- **Industrial domain expertise** and complex business logic
- **Comprehensive form handling** with validation and error management
- **Real-time data synchronization** with Supabase
- **Mobile-first responsive design** principles

## 📊 Project Stats

- **Components**: 50+ reusable React components
- **Custom Hooks**: 15+ specialized business logic hooks
- **Database Tables**: Comprehensive production data schema
- **Calculations**: 20+ automated industrial calculations
- **Mobile Responsive**: 100% mobile-optimized interface
- **TypeScript Coverage**: Full type safety implementation

## 🎯 Technical Achievements

- **Complex State Management**: Multi-step forms with interdependent calculations
- **Real-time Updates**: Live data synchronization across multiple users
- **Performance Optimization**: Debounced calculations and memoized values
- **Data Integrity**: Comprehensive validation and error handling
- **User Experience**: Intuitive interface for complex industrial processes
- **Scalability**: Modular architecture supporting future enhancements

---

⭐ **Star this repository** if you find it interesting or useful for your projects!

**Production Pulse** - Where industrial precision meets modern web development.