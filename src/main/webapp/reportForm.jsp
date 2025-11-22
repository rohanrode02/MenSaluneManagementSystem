<div class="container mt-5">
    <h4 class="text-danger mb-4" style="font-weight:700;">Generate Report</h4>
    <div class="card shadow-sm">
              <div class="card-body">
              
              
<form action="adminPage" method="get">


    <input type="hidden" name="page" value="invoiceReport" class="form-control">

    From Date: <input type="date" name="from" required class="form-control"><br><br>
    To Date: <input type="date" name="to" required class="form-control"><br><br>

    <button type="submit" class="btn btn-primary">Generate Report</button>
</form>

 <div class="card-footer text-center small text-muted mt-4">
                © Men's Salon Management System
              </div>
            </div>
          </div>