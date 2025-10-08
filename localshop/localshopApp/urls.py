"""localshop URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/3.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path

from localshopApp import views

urlpatterns = [

    path('', views.login, name="login"),
    path('logout', views.logout, name="logout"),
    path('logincode', views.logincode, name="logincode"),
    path('register', views.register, name="register"),
    path('registercode', views.registercode, name="registercode"),
    path('admin_home' ,views.admin_home, name="admin_home"),
    path('approve_shop', views.approve_shop, name="approve_shop"),
    path('acceptshop/<int:id>', views.acceptshop, name="acceptshop"),
    path('rejectshop/<int:id>', views.rejectshop, name="rejectshop"),
    path('search_shop', views.search_shop, name="search_shop"),
    path('manage_product_category', views.manage_product_category, name="manage_product_category"),
    path('manage_product_category_search', views.manage_product_category_search, name="manage_product_category_search"),

    path('add_category', views.add_category, name="add_category"),
    path('addcategorycode', views.addcategorycode, name="addcategorycode"),
    path('deletecategory/<int:id>', views.deletecategory, name="deletecategory"),




    path('shop_home', views.shop_home, name="shop_home"),
    path('view_forecast', views.view_forecast, name="view_forecast"),


    path('delivery_code', views.delivery_code, name="delivery_code"),
    path('editdeliveryboy/<int:id>', views.editdeliveryboy, name="editdeliveryboy"),
    path('editdelivery_code', views.editdelivery_code, name="editdelivery_code"),
    path('delete_deliveryboy/<int:id>', views.delete_deliveryboy, name="delete_deliveryboy"),
    path('add_delivery_boy', views.add_delivery_boy, name="add_delivery_boy"),
    path('add_mang_delivery_boys', views.add_mang_delivery_boys, name="add_mang_delivery_boys"),

    path('delete_product/<int:id>', views.delete_product, name="delete_product"),
    path('edit_product_code', views.edit_product_code, name="edit_product_code"),
    path('edit_product/<int:id>', views.edit_product, name="edit_product"),
    path('product_code', views.product_code, name="product_code"),
    path('add_product', views.add_product, name="add_product"),
    path('add_mang_product_bycategory', views.add_mang_product_bycategory, name="add_mang_product_bycategory"),
    path('search_product', views.search_product, name="search_product"),

    path('service_executive_home', views.service_executive_home, name="service_executive_home"),
    path('view_bill/<id>', views.view_bill, name="view_bill"),
    path('deletecart/<id>', views.deletecart, name="deletecart"),
    path('deletebill/<id>', views.deletebill, name="deletebill"),
    path('finishbill', views.finishbill, name="finishbill"),
    path('finishpost', views.finishpost, name="finishpost"),
    path('staff_bill', views.staff_bill, name="staff_bill"),
    path('new_bill', views.new_bill, name="new_bill"),
    path('view_bill1/<id>', views.view_bill1, name="view_bill1"),
    path('add_new_item', views.add_new_item, name="add_new_item"),
    path('addcartproduct', views.addcartproduct, name="addcartproduct"),
    path('staff_report', views.staff_report, name="staff_report"),
    path('searchbill', views.searchbill, name="searchbill"),
    path('admin_chat', views.admin_chat, name="admin_chat"),


path('shop_chat', views.shop_chat, name='shop_chat'),
path('plot', views.plot, name='plot'),
path('chatview', views.chatview, name='chatview'),
path('coun_msg/<int:id>', views.coun_msg, name='coun_msg'),
path('coun_insert_chat/<str:msg>/<int:id>', views.coun_insert_chat, name='coun_insert_chat'),


]