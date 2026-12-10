import { useEffect } from 'react'

const widgetOrigin = 'https://widget.clutch.co'
const companyId = import.meta.env.VITE_CLUTCH_COMPANY_ID?.trim() ?? ''
const widgetType = import.meta.env.VITE_CLUTCH_WIDGET_TYPE?.trim() ?? ''
const height = import.meta.env.VITE_CLUTCH_WIDGET_HEIGHT?.trim() || '45'
const configured = /^\d+$/.test(companyId) && /^\d+$/.test(widgetType) && /^\d+$/.test(height)

export function ClutchReviewWidget() {
  useEffect(() => {
    if (!configured) return

    const script = document.createElement('script')
    script.src = `${widgetOrigin}/static/js/widget.js`
    script.async = true
    document.body.appendChild(script)

    return () => script.remove()
  }, [])

  if (!configured) return null

  return (
    <div
      className="clutch-widget"
      data-url={widgetOrigin}
      data-widget-type={widgetType}
      data-height={height}
      data-nofollow="true"
      data-clutchcompany-id={companyId}
    />
  )
}
