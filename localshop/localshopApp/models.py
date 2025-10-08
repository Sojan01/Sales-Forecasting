from django.db import models
# Create your models here.
class login_table(models.Model):
    username=models.CharField(max_length=20)
    password=models.CharField(max_length=20)
    type=models.CharField(max_length=70)
class user_table(models.Model):
    LOGIN=models.ForeignKey(login_table,on_delete=models.CASCADE)
    first_name=models.CharField(max_length=60)
    last_name=models.CharField(max_length=60)
    age=models.BigIntegerField()
    gender=models.CharField(max_length=60)
    address=models.CharField(max_length=60)
    email=models.CharField(max_length=60)
    phone=models.BigIntegerField()
class shop_table(models.Model):
    LOGIN=models.ForeignKey(login_table,on_delete=models.CASCADE)
    shopname=models.CharField(max_length=60)
    place=models.CharField(max_length=60)
    ownername=models.CharField(max_length=80)
    phone=models.BigIntegerField()
    email=models.CharField(max_length=60)
    latitude=models.CharField(max_length=60)
    longitude=models.CharField(max_length=60)

class category_table(models.Model):
    category=models.CharField(max_length=60)


class product_details_table(models.Model):
    productname=models.CharField(max_length=60)
    PRODUCTIMAGE=models.FileField()
    PRICE=models.FloatField(max_length=60)
    STOCK=models.CharField(max_length=60)
    CATEGORYID=models.ForeignKey(category_table,on_delete=models.CASCADE)
    SHOPID=models.ForeignKey(shop_table,on_delete=models.CASCADE)
    QTY=models.BigIntegerField()
    UNIT=models.CharField(max_length=60)



class staff_table(models.Model):
    loginid=models.ForeignKey(login_table,on_delete=models.CASCADE)
    shopid=models.ForeignKey(shop_table,on_delete=models.CASCADE)
    name=models.CharField(max_length=60)
    age=models.CharField(max_length=60)
    gender=models.CharField(max_length=60)
    address=models.CharField(max_length=60)
    phone=models.BigIntegerField()
    email=models.CharField(max_length=60)



class order_table(models.Model):
    STAFF = models.ForeignKey(staff_table, on_delete=models.CASCADE)
    username=models.CharField(max_length=50)
    phoneno=models.BigIntegerField()
    status = models.CharField(max_length=20)
    date = models.DateField()
    total = models.BigIntegerField()

class order_item_table(models.Model):
    ORDER = models.ForeignKey(order_table, on_delete=models.CASCADE)
    PRODUCT = models.ForeignKey(product_details_table, on_delete=models.CASCADE)
    quantity = models.BigIntegerField()
    status = models.CharField(max_length=60)
    amount = models.CharField(max_length=10)






class chat_table(models.Model):
    fromid=models.ForeignKey(login_table,on_delete=models.CASCADE,related_name="aa")
    toid=models.ForeignKey(login_table,on_delete=models.CASCADE,related_name="bb")
    massage=models.CharField(max_length=60)
    date=models.DateField()
