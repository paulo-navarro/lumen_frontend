import { useState } from 'react'
import { Sidebar } from './Sidebar'
import { Header } from './Header'
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from './ui/card'
import { Users, ListTodo, Lightbulb } from 'lucide-react'

const statsCards = [
  {
    title: 'Students',
    value: '2,350',
    description: '+180.1% from last month',
    icon: Users,
    trend: 'up'
  },
  {
    title: 'Courses',
    value: '12,234',
    description: '+19% from last month',
    icon: Lightbulb,
    trend: 'up'
  },
  {
    title: 'Classes',
    value: '15',
    description: '+2.1% from last month',
    icon: ListTodo,
    trend: 'up'
  }
]

export function DashboardLayout() {
  const [sidebarOpen, setSidebarOpen] = useState(false)

  const toggleSidebar = () => setSidebarOpen(!sidebarOpen)

  return (
    <div className="flex h-screen bg-background">
      <Sidebar isOpen={sidebarOpen} onToggle={toggleSidebar} />
      
      <div className="flex flex-1 flex-col overflow-hidden lg:ml-0">
        <Header onMenuToggle={toggleSidebar} />
        
        <main className="flex-1 overflow-y-auto p-6">
          <div className="space-y-6">

            {/* Stats Grid */}
            <div className="grid gap-4 md:grid-cols-2 lg:grid-cols-4">
              {statsCards.map((card, index) => {
                const Icon = card.icon
                return (
                  <Card key={index}>
                    <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2">
                      <CardTitle className="text-sm font-medium">
                        {card.title}
                      </CardTitle>
                      <Icon className="h-4 w-4 text-muted-foreground" />
                    </CardHeader>
                    <CardContent>
                      <div className="text-2xl font-bold">{card.value}</div>
                      <p className="text-xs text-muted-foreground">
                        {card.description}
                      </p>
                    </CardContent>
                  </Card>
                )
              })}
            </div>
          </div>
        </main>
      </div>
    </div>
  )
}