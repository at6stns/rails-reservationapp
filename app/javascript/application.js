// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

document.addEventListener("turbo:load", () => {

  const button = document.getElementById("menu-button");
  const menu = document.getElementById("dropdown-menu");

  if (button && menu) {
    button.addEventListener("click", () => {
      menu.classList.toggle("show");
    });
  }

});

document.addEventListener("turbo:load", () => {

  const buttons = document.querySelectorAll(".action-button");

  buttons.forEach((button) => {

    button.addEventListener("click", () => {

      const menu =
        button.nextElementSibling;

      menu.classList.toggle("show");

    });

  });

});