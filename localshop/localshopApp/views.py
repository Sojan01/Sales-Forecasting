from django.contrib import auth
from django.contrib.auth.decorators import login_required
from django.core.files.storage import FileSystemStorage
from django.db.models import Q
from django.http import HttpResponse, JsonResponse
from django.shortcuts import render, redirect
from datetime import datetime
from .maincode import forecast_date
# Create your views here.
from localshopApp.models import *
def login(request):
    return render(request, "public/loginindex.html")
def logout(request):
    auth.logout(request)
    return render(request, "public/loginindex.html")


def logincode(request):
    uname=request.POST['textfield']
    pswrd=request.POST['textfield2']
    try:
        obj = login_table.objects.get(username=uname, password=pswrd)
        if obj.type == 'admin':
            request.session['lid'] = obj.id
            ob1=auth.authenticate(username='admin',password='admin')
            if ob1 is not None:
                auth.login(request,ob1)
            return HttpResponse('''<script>window.location="/admin_home"</script>''')
        elif obj.type == 'shop':
            request.session['lid'] = obj.id
            ob=shop_table.objects.get(LOGIN__id=obj.id)
            request.session['img']='/media/img.png'
            request.session['sname']=ob.shopname
            request.session['lsid']=ob.id
            ob1 = auth.authenticate(username='admin', password='admin')
            if ob1 is not None:
                auth.login(request, ob1)
            # return HttpResponse('''<script>window.location="/service_executive_home"</script>''')
            return HttpResponse('''<script>window.location="/shop_home"</script>''')
        elif obj.type == 'staff':
            obs=staff_table.objects.get(loginid__id=obj.id)

            request.session['l_sid'] = obs.shopid.id
            request.session['lid'] = obj.id
            ob1 = auth.authenticate(username='admin', password='admin')
            if ob1 is not None:
                auth.login(request, ob1)
            return HttpResponse('''<script>window.location="/service_executive_home"</script>''')
        else:
            return HttpResponse('''<script>;window.location="/"</script>''')
    except:
        return HttpResponse('''<script>window.location="/"</script>''')
def register(request):
    return render(request, "public/register.html")
def registercode(request):
    print(request.POST)
    sname=request.POST['Input']
    place=request.POST['Input1']
    owner=request.POST['Input2']
    ph=request.POST['Input3']
    email=request.POST['Input4']
    lat=request.POST['Input5']
    long=request.POST['Input6']
    uname= request.POST['Input7']
    pas=request.POST['Input8']
    obj=login_table()
    obj.username=uname
    obj.password=pas
    obj.type="pending"
    obj.save()
    objj=shop_table()
    objj.shopname=sname
    objj.place=place
    objj.ownername=owner
    objj.phone=ph
    objj.email=email
    objj.latitude=lat
    objj.longitude=long
    objj.LOGIN=obj
    objj.save()
    return HttpResponse('''<script>window.location="/"</script>''')


@login_required(login_url='/')
def admin_home(request):
    return render(request, "admin/index.html")

@login_required(login_url='/')
def approve_shop(request):
    ob=shop_table.objects.all()
    print(ob,"jjjjjjjjjjjjj")
    return render(request, "admin/approve shop.html", {'kk':ob})

@login_required(login_url='/')
def deletecategory(request,id):
    ob=category_table.objects.get(id=id)
    ob.delete()
    return HttpResponse('''<script>window.location="/manage_product_category"</script>''')

@login_required(login_url='/')
def manage_product_category(request):
    ob=category_table.objects.all()
    return render(request, "admin/manage product category.html", {'val':ob})


@login_required(login_url='/')
def add_category(request):
    return render(request, "admin/add category.html")

@login_required(login_url='/')
def addcategorycode(request):
    cate=request.POST['textfield']
    ob=category_table()
    ob.category=cate
    ob.save()
    return HttpResponse('''<script>window.location="/manage_product_category"</script>''')

@login_required(login_url='/')
def manage_product_category_search(request):
    c=request.POST['textfield']
    ob=category_table.objects.filter(category__istartswith=c)
    return render(request, "admin/manage product category.html", {'val':ob, 'c':c})

@login_required(login_url='/')
def acceptshop(request,id):
    ob=login_table.objects.get(id=id)
    ob.type='shop'
    ob.save()
    return HttpResponse('''<script>window.location="/approve_shop"</script>''')

@login_required(login_url='/')
def rejectshop(request,id):
    ob=login_table.objects.get(id=id)
    ob.type='reject'
    ob.save()
    return HttpResponse('''<script>window.location="/approve_shop"</script>''')





@login_required(login_url='/')
def search_shop(request):
    name=request.POST['shop']
    ob=shop_table.objects.filter(shopname__icontains=name)
    if len(ob)==0:
        kk="NOT FOUND"
    else:
        kk=ob
    return render(request, "admin/approve shop.html", {'nm':name, "kk":kk})


import calendar

@login_required(login_url='/')
def shop_home(request):
    sid=request.session['lsid']

    ob=order_table.objects.filter(STAFF__shopid__id=sid ,status='completed', date__month=datetime.now().month,
                                    date__year=datetime.now().year)

    mt=0
    mc=len(ob)
    print(ob)
    print("mc",mc)
    for i in ob:
        mt+=i.total
    ob = order_table.objects.filter(STAFF__shopid__id=sid ,status='completed',date__year=datetime.now().year)
    print(ob,"============")
    yt = 0
    yc = len(ob)
    for i in ob:
        yt += i.total
    elist = []
    for i in range(1, 13):
        obin = order_table.objects.filter(STAFF__shopid__id=sid ,status='completed', date__month=i,
                                    date__year=datetime.now().year)
        listsum = 0
        for j in obin:
            listsum += j.total
        elist.append(listsum)
    print(elist, "expl")
    current_year = datetime.now().year
    current_month = datetime.now().month
    ilist=[]
    dl=[]
    # Get the number of days in the current month
    days_in_month = calendar.monthrange(current_year, current_month)[1]
    for i in range(1, int(days_in_month)+1):
        dl.append(i)
        specific_date = datetime(datetime.now().year, datetime.now().month, i)
        obin = order_table.objects.filter(STAFF__shopid__id=sid ,status='completed', date=specific_date)
        listsum = 0
        for j in obin:
            listsum += j.total
        ilist.append(listsum)
    print(ilist)

    return render(request, "shop/userindex.html",{"mc":mc,"mt":mt,"yc":yc,"yt":yt,"expl":elist,'ilist':ilist,"nd":dl})

@login_required(login_url='/')
def add_delivery_boy(request):
    return render(request, "shop/add delivery boy.html")

@login_required(login_url='/')
def delivery_code(request):
    name=request.POST['textfield']
    age=request.POST['textfield2']
    gender=request.POST['radiobutton']
    address=request.POST['textfield3']
    email=request.POST['textfield4']
    phone=request.POST['textfield5']
    username=request.POST['textfield6']
    password=request.POST['textfield7']
    obj=login_table()
    obj.username=username
    obj.password=password
    obj.type='staff'
    obj.save()
    ob=staff_table()
    ob.name=name
    ob.age=age
    ob.gender=gender
    ob.address=address
    ob.email=email
    ob.phone=phone
    ob.loginid = obj
    ob.shopid = shop_table.objects.get(LOGIN_id=request.session['lid'])
    ob.save()
    return HttpResponse('''<script>window.location="/add_mang_delivery_boys"</script>''')
@login_required(login_url='/')
def editdeliveryboy(request,id):
    request.session['ed']=id
    ob=staff_table.objects.get(id=id)
    return render(request, "shop/edit delivery boy.html", {"val":ob})

@login_required(login_url='/')
def editdelivery_code(request,):
    name=request.POST['textfield']
    age=request.POST['textfield2']
    gender=request.POST['radiobutton']
    address=request.POST['textfield3']
    email=request.POST['textfield4']
    phone=request.POST['textfield5']


    ob=staff_table.objects.get(id=request.session['ed'])
    ob.name=name
    ob.age=age
    ob.gender=gender
    ob.address=address
    ob.email=email
    ob.phone=phone
    ob.save()
    return HttpResponse('''<script>window.location="/add_mang_delivery_boys"</script>''')

@login_required(login_url='/')
def delete_deliveryboy(request,id):
    ob=staff_table.objects.get(id=id)
    ob.delete()
    return HttpResponse('''<script>window.location="/add_mang_delivery_boys"</script>''')



@login_required(login_url='/')
def add_mang_delivery_boys(request):
    ob2= staff_table.objects.filter(shopid__LOGIN=request.session['lid'])
    return render(request, "shop/add&mang delivery boys.html", {'val':ob2})

@login_required(login_url='/')
def delete_product(request, id):

    ob = product_details_table.objects.get(id=id)
    ob.delete()
    return HttpResponse('''<script>window.location="/add_mang_product_bycategory"</script>''')


@login_required(login_url='/')
def edit_product_code(request):
    try:
        cat=request.POST['select']
        nm=request.POST['textfield']
        img=request.FILES['file']
        fs=FileSystemStorage()
        fn=fs.save(img.name,img)
        prc=request.POST['textfield2']
        stk=request.POST['textfield3']
        qty=request.POST['textfield4']
        unt=request.POST['textfield5']

        ob=product_details_table.objects.get(id=request.session['p_id'])
        ob.productname=nm
        ob.PRICE=prc
        ob.STOCK=stk
        ob.QTY=qty
        ob.UNIT=unt
        ob.CATEGORYID=category_table.objects.get(id=cat)
        ob.SHOPID=shop_table.objects.get(LOGIN__id=request.session['lid'])
        ob.PRODUCTIMAGE=fn
        ob.save()
        return HttpResponse('''<script>window.location="/add_mang_product_bycategory"</script>''')
    except:
        cat = request.POST['select']
        nm = request.POST['textfield']
        prc = request.POST['textfield2']
        stk = request.POST['textfield3']
        qty = request.POST['textfield4']
        unt = request.POST['textfield5']

        ob = product_details_table.objects.get(id=request.session['p_id'])
        ob.productname = nm
        ob.PRICE = prc
        ob.STOCK = stk
        ob.QTY = qty
        ob.UNIT = unt
        ob.CATEGORYID = category_table.objects.get(id=cat)
        ob.SHOPID = shop_table.objects.get(LOGIN__id=request.session['lid'])
        ob.save()
        return HttpResponse(
            '''<script>window.location="/add_mang_product_bycategory"</script>''')


@login_required(login_url='/')
def edit_product(request, id):
    request.session['p_id'] = id
    ob = product_details_table.objects.get(id=id)
    ob1=category_table.objects.all()
    return render(request, "shop/edit product.html", {'val1': ob, 'val': ob1})

@login_required(login_url='/')
def product_code(request):
    cat=request.POST['select']
    nm=request.POST['textfield']
    img=request.FILES['file']
    fs=FileSystemStorage()
    fn=fs.save(img.name,img)
    prc=request.POST['textfield2']
    stk=request.POST['textfield3']
    qty=request.POST['textfield4']
    unt=request.POST['textfield5']

    ob=product_details_table()
    ob.productname=nm
    ob.PRICE=prc
    ob.STOCK=stk
    ob.QTY=qty
    ob.UNIT=unt
    ob.CATEGORYID=category_table.objects.get(id=cat)
    ob.SHOPID=shop_table.objects.get(LOGIN__id=request.session['lid'])
    ob.PRODUCTIMAGE=fn
    ob.save()
    return HttpResponse('''<script>window.location="/add_mang_product_bycategory"</script>''')

@login_required(login_url='/')
def add_product(request):
    ob=category_table.objects.all()
    return render(request, "shop/add product.html", {'val':ob})

@login_required(login_url='/')
def add_mang_product_bycategory(request):
    ob1=product_details_table.objects.filter(SHOPID__LOGIN__id=request.session['lid'])
    return render(request, "shop/add&mang product by category.html", {'val':ob1})

@login_required(login_url='/')
def search_product(request):
    name=request.POST['product']
    ob1=product_details_table.objects.filter(productname__icontains=name,SHOPID__LOGIN__id=request.session['lid'])
    if len(ob1) == 0:
        return HttpResponse('''<script>alert("Not Found");window.location="/add_mang_product_bycategory"</script>''')
    else:
     return render(request, "shop/add&mang product by category.html", {'val':ob1})


@login_required(login_url='/')
def service_executive_home(request):
    return render(request, "staff/serviceindex1.html")


@login_required(login_url='/')
def staff_bill(request):
    ob=order_table.objects.filter(STAFF__loginid__id=request.session['lid'],status='pending')

    return render(request, "staff/bill.html",{"val":ob})

@login_required(login_url='/')
def view_bill(request,id):
    request.session['oid']=id
    ob=order_item_table.objects.filter(ORDER__id=id)
    t=0
    if len(ob)>0:
        t=ob[0].ORDER.total
    return render(request, "staff/bill1.html",{"val":ob,"t":t})

@login_required(login_url='/')
def view_bill1(request,id):
    request.session['oid']=id
    ob=order_item_table.objects.filter(ORDER__id=id)
    t=0
    if len(ob)>0:
        t=ob[0].ORDER.total
    return render(request, "staff/bill11.html",{"val":ob,"t":t})

@login_required(login_url='/')
def deletecart(request,id):

    ob=order_item_table.objects.get(id=id)
    pob=ob.PRODUCT
    pob.STOCK=int(pob.STOCK)+int(ob.quantity)
    pob.save()

    oob=ob.ORDER
    oob.total-=int(ob.amount)
    oob.save()
    ob.delete()

    id=request.session['oid']

    return redirect("/view_bill/" + str(id))

@login_required(login_url='/')
def finishbill(request):
    return render(request,"staff/finish.html")

@login_required(login_url='/')
def finishpost(request):
    name=request.POST['name']
    ph=request.POST['ph']
    ob=order_table.objects.get(id=request.session['oid'])
    ob.username=name
    ob.phoneno=ph
    ob.status ='completed'
    ob.save()
    return redirect("/staff_bill")

@login_required(login_url='/')
def deletebill(request,id):
    oid=id
    oob1=order_item_table.objects.filter(ORDER__id=id)
    for i in oob1:
        id=i.id

        ob=order_item_table.objects.get(id=id)
        pob=ob.PRODUCT
        pob.STOCK=int(pob.STOCK)+int(ob.quantity)
        pob.save()

        oob=ob.ORDER
        oob.total-=int(ob.amount)
        oob.save()
        ob.delete()

    ob=order_table.objects.get(id=oid)
    ob.delete()

    return redirect("/staff_bill")

@login_required(login_url='/')
def new_bill(request):
    ob=order_table()
    ob.STAFF = staff_table.objects.get(loginid__id=request.session['lid'])
    ob.username='na'
    ob.phoneno=0
    ob.status = 'pending'
    ob.date = datetime.today()
    ob.total = 0
    ob.save()
    id=ob.id
    request.session['oid']=id

    return redirect("/view_bill/"+str(id))
@login_required(login_url='/')
def add_new_item(request):
    ob=product_details_table.objects.filter(SHOPID__id=request.session['l_sid'])


    return render(request,"staff/view_product.html",{"val":ob})
@login_required(login_url='/')
def staff_report(request):
    ob = order_table.objects.filter(STAFF__loginid__id=request.session['lid']).exclude(status='pending')
    t=0
    for i in ob:
        t+=i.total
    return render(request,"staff/report.html",{"val":ob,"t":t})

@login_required(login_url='/')
def searchbill(request):
    d=request.POST['d']
    ob = order_table.objects.filter(STAFF__loginid__id=request.session['lid'],date=d).exclude(status='pending')
    t=0
    for i in ob:
        t+=i.total
    return render(request,"staff/report.html",{"val":ob,"t":t,"d":d})

@login_required(login_url='/')
def addcartproduct(request):
    qty=request.POST['qty']
    id=request.POST['id']
    obp=product_details_table.objects.get(id=id)
    obp.STOCK=int(obp.STOCK)-int(qty)
    obp.save()
    obo=order_table.objects.get(id=request.session['oid'])
    obo.total+=int(qty)*int(obp.PRICE)
    obo.save()

    oboi=order_item_table.objects.filter(ORDER =obo,PRODUCT =obp)
    if len(oboi)==0:
        oboi=order_item_table()
        oboi.ORDER =obo
        oboi.PRODUCT =obp
        oboi.quantity = qty
        oboi.status = 'pending'
        oboi.amount =int(qty)*int(obp.PRICE)
        oboi.save()
    else:
        oboi=oboi[0]
        oboi.quantity = int(oboi.quantity)+int(qty)
        oboi.status = 'pending'
        oboi.amount = (int(oboi.quantity)) * int(obp.PRICE)
        oboi.save()

    return redirect("/view_bill/" + str(request.session['oid']))
def date_range(start_date, end_date):
    from datetime import datetime, timedelta
    dates = []
    current_date = start_date
    while current_date <= end_date:
        dates.append(current_date.strftime('%Y-%m-%d'))
        current_date += timedelta(days=1)
    return dates

def view_forecast(request):


    ob5 = order_item_table.objects.filter(PRODUCT__SHOPID__LOGIN_id=request.session['lid'])

    oids = [i.ORDER.id for i in ob5]

    oborder = order_table.objects.filter(id__in=oids).order_by('date')

    if not oborder.exists():
        return render(request, "forecast.html", {'x': [], "y": []})

    mindate = oborder.first().date
    maxdate = oborder.last().date

    dates = date_range(mindate, maxdate)
    resultlist = []
    productlist=[]

    ob=product_details_table.objects.filter(SHOPID__LOGIN__id=request.session['lid'])
    for product in ob:
        ob5 = order_item_table.objects.filter(PRODUCT__id=product.id)
        qty=0
        for j in ob5:
            qty+=int(j.quantity)

        x, y = [], []

        for index, date_str in enumerate(dates):
            date_obj = datetime.strptime(date_str, '%Y-%m-%d').date()  # Convert to DateField format
            x.append(index + 1)

            total_amount = sum(float(order.quantity) for order in order_item_table.objects.filter(PRODUCT__id=product.id, ORDER__date=date_obj))
            y.append(total_amount)

        if not y:
            return render(request, "forecast.html", {'x': x, "y": []})
        print(x)
        print(y)
        res = forecast_date(x, y)
        rr=[]
        for i in res:
            if i<0:
                rr.append(0)
            else:
                rr.append(round(i,2))
        resultlist.append(rr)
        productlist.append([product.productname,product.PRODUCTIMAGE.url])
    print(productlist)
    print(resultlist)
    res=[]
    for i in range(len(resultlist)):
        r={"img":productlist[i][1],"name":productlist[i][0],"res":resultlist[i]}
        res.append(r)
    return render(request, "forecast.html", {'x': list(range(1, len(res) + 1)), "y":res})



@login_required(login_url='/')
def admin_chat(request):

    return render(request, "fur_chat.html")



@login_required(login_url='/')
def plot(request):
    val=request.GET['val'].replace("[","").replace("]","").replace("%20","").replace(" ","").split(",")
    n=request.GET['n']
    r=[]
    for i in val:
        print(i)
        r.append(float(i))
    return render(request, "forecast1.html",{"n":n,"v":r})


@login_required(login_url='/')
def shop_chat(request):

    return render(request, "fur_chat1.html")


def chatview(request):
    ob = shop_table.objects.all()
    d=[]
    for i in ob:
        r={"name":i.shopname,'photo':'/media/chat.jpg','email':i.email,'loginid':i.LOGIN.id}
        d.append(r)
    return JsonResponse(d, safe=False)



def coun_insert_chat(request,msg,id):
    print("===",msg,id)
    ob=chat_table()
    ob.fromid=login_table.objects.get(id=request.session['lid'])
    ob.toid=login_table.objects.get(id=id)
    ob.massage=msg
    ob.date=datetime.now().strftime("%Y-%m-%d")
    ob.save()

    return JsonResponse({"task":"ok"})
    # refresh messages chatlist



def coun_msg(request,id):

    ob1=chat_table.objects.filter(fromid__id=id,toid__id=request.session['lid'])
    ob2=chat_table.objects.filter(fromid__id=request.session['lid'],toid__id=id)
    combined_chat = ob1.union(ob2)
    combined_chat=combined_chat.order_by('id')
    res=[]
    for i in combined_chat:
        res.append({"from_id":i.fromid.id,"msg":i.massage,"date":i.date,"chat_id":i.id})
    try:
        obu=shop_table.objects.get(LOGIN__id=id)


        return JsonResponse({"data":res,"name":obu.shopname,"photo":'/media/chat.jpg',"user_lid":obu.LOGIN.id})
    except:
        return JsonResponse({"data":res,"name":"Admin","photo":'/media/chat.jpg',"user_lid":"1"})
