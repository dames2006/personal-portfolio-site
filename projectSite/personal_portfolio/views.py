from django.shortcuts import render
from django.http import HttpResponse


# Create your views here.
def test_view(request):
    html = '<html><body> <h1 style="text-align: center; color: red;"> Hello! If you are seeing this. the view works!!! </h1> </body></html>'

    return HttpResponse(html)
