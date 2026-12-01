// Keep the panel and its form in the native modal until its exit transition ends.
export const dismissDialog = (dialog) => {
  if (!dialog.open || dialog.hasAttribute("data-admin-closing")) return
  dialog.setAttribute("data-admin-closing", "")
  dialog.inert = true
  const panel = dialog.querySelector(".admin-mobile-menu-panel, .admin-picture-drawer-shell") || dialog
  const transitions = panel.getAnimations?.() || []
  const finish = () => {
    if (dialog.open && dialog.hasAttribute("data-admin-closing")) dialog.close()
    dialog.removeAttribute("data-admin-closing")
    dialog.inert = false
  }
  if (transitions.length) Promise.allSettled(transitions.map((transition) => transition.finished)).then(finish)
  else finish()
}

document.querySelectorAll("dialog").forEach((dialog) => {
  dialog.addEventListener("cancel", (event) => {
    event.preventDefault()
    dismissDialog(dialog)
  })
})
