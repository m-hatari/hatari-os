// Quiz hors-ligne : chaque bouton porte data-bon="1" s'il est correct.
document.querySelectorAll('.quiz').forEach(function (q) {
  q.querySelectorAll('button').forEach(function (b) {
    b.addEventListener('click', function () {
      q.querySelectorAll('button').forEach(function (x) {
        x.classList.add(x.dataset.bon ? 'bon' : 'faux');
        x.disabled = true;
      });
      var r = q.querySelector('.reponse');
      if (r) r.style.display = 'block';
    });
  });
});
