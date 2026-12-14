from django.shortcuts import render
from django.http import HttpResponse
from django.template import loader
from django.template import Context, Template


# Create your views here.
def test_view(request):
    context = None
    return render(request, "personal_portfolio/index.html", context)