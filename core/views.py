from django.views.decorators.http import require_http_methods
from django.shortcuts import render


@require_http_methods(["GET"])
def index(request):
    """Serve the single-page tool. All session parsing happens in the browser;
    the server never receives or stores any session data."""
    return render(request, "index.html")
