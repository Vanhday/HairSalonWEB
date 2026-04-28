import { createFileRoute, useNavigate } from '@tanstack/react-router'
import { useEffect } from 'react'
import { ReportsPage } from '@/components/RevenueReportPage'
import { useAuth } from '@/contexts/AuthContext'

export const Route = createFileRoute('/admin/report/')({
  component: RouteComponent,
})

function RouteComponent() {
  const { user } = useAuth()
  const navigate = useNavigate()

  useEffect(() => {
    if (user && (user.role === 'receptionist' || user.role === 'barber')) {
      navigate({ to: '/admin' })
    }
  }, [user, navigate])

  if (!user || user.role === 'receptionist' || user.role === 'barber') {
    return null
  }

  return <ReportsPage />
}
