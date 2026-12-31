using System;
using Windows.UI.ViewManagement;
using Windows.UI.Xaml.Controls;
namespace H4SoulsXbox {
 public sealed partial class MainPage : Page {
  private bool tentouLocal;
  public MainPage() {
   InitializeComponent();
   ApplicationView.GetForCurrentView().TryEnterFullScreenMode();
   Jogo.Navigate(new Uri("https://haypper.github.io/H4YZ1N-Souls-Xbox/"));
  }
  private void Jogo_NavigationFailed(object sender, WebViewNavigationFailedEventArgs e) {
   if (tentouLocal) return;
   tentouLocal = true;
   Jogo.Navigate(new Uri("ms-appx-web:///index.html"));
  }
 }
}
