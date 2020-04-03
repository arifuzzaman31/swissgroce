              <div class="profile bg-shadow xs-mb15">
                  <div class="user-avatar">
                      <!-- start avatar -->
                      <a href="#">
                          <img src="{{asset('assets/image/user/avatar.jpg')}}" class="img-fluid" alt="User-profile-avatar">
                      </a>
                      <p>John Doe</p>
                      <!--end avatar -->
                  </div>

                  <nav>
                      <ul>
                          <li><a href="{{ route('user.profile') }}"> <i class='lni lni-alarm-clock'></i> Deshboard</a></li>
                          <li><a href="{{ route('user.information') }}"><i class='lni lni-user'></i> Information Update </a></li>
                          <li><a href="{{ route('user.order') }}"> <i class='lni lni-menu'></i> Order History</a></li>
                          <li><a href="#"><i class='lni lni-wallet'></i> Wallet</a></li>
                          <li><a href="#"> <i class='lni lni-cart'></i> Order View</a></li>
                          <li><a href="{{ route('user.change.password')}}"> <i class='lni lni-pencil-alt'></i> Change Password</a></li>
                          <li><i class='lni lni-lock'></i><form method="POST" action="{{ route('logout') }}"> @csrf <a type="button">Logout</a></form></li>
                      </ul>
                  </nav>
              </div>
