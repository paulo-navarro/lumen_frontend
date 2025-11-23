import type { RouteObject } from 'react-router-dom'
import { lazy } from 'react'

const DashboardLayout = lazy(() => import('@/components/DashboardLayout').then(m => ({ default: m.DashboardLayout })))

const Home = lazy(() => import('@/components/home').then(m => ({ default: m.Home })))
const Settings = lazy(() => import('@/components/settings').then(m => ({ default: m.Settings })))
const Users = lazy(() => import('@/components/users').then(m => ({ default: m.Users })))

export const routes: RouteObject[] = [
  {
    element: <DashboardLayout />,
    children: [
      {
        path: '/',
        element: <Home />,
      },
      {
        path: '/settings',
        element: <Settings />,
      },
      {
        path: '/users',
        element: <Users />,
      },
    ],
  },
]
