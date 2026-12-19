Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693438;
	b=Rrr+LkNUxIklVUbyYQD2h7WUFDAAYZs7mNrNKu6IhSo1JCr9lmxwfigQI8l5mZbuRu0u
	 AMzojRvXguyQRAuVcHex5ou3UZ1pqgwaYPBjlj2YhVljdR9BSUoBpYsSYBmrmDLV2zRHG
	 mKnMPB8oCQXa5Q3fb416ET6XDeJemYs8qegSUNMXVr57RvpNSumXZypDkNJr//1KYnAsP
	 PWeHRn4h+Fxk2TJz0v/WlCU6As5C3p8UpuM43wcVGtiKjcO07tYpJUgOvli3WymxVu+Wu
	 9+6KB6SXTpzyOsfyyTJ5ouFmdtKkP2DlVGHuGBvFXcWaeh60KjZ9/E+IQVuJzgthtpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O0NPCEq0MNLxkJwAiuptLhOoX72uq20HhwcVWJaO9fw=;
	b=0If4wleaAPNZV8JUQJ9WgaQXQlZBnbGlQJ5wfQgkFX1PxnxRLFZA9YmAByfGGZoQkMRe
	 wfzeMGfNK37SxzLZJ2qWRDqZgpa+NQCeM53xQlydwBxZtvDoKQQqLdVPwuDCubSO/b31B
	 4bkigHu5Y03w2BK2rhSlNHQ2GSFPSje5oWyvLamEJjognWE6NFhmkt3x5pL9B05N2Idno
	 M5PNDCDp0krIoGmGcQ+7OeSnu16JZmJ7YIke7n+lQSUXcDkWU3cnQsG6sA8koJqF5o1oh
	 srWpZ1OgKSiz40469nPQDwN44hJLCNoX0EauGW5mVJNb4i5Ev9Gvm7FF/f0rLVE6ybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQTku2wm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310D1606A32F;
	Sat, 19 Dec 2026 15:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQTku2wm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33851F000DE;
	Sat, 19 Dec 2026 15:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693437;
	bh=O0NPCEq0MNLxkJwAiuptLhOoX72uq20HhwcVWJaO9fw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gQTku2wmrGMytZMfnEvREUgTjxwLiOCIJ/7r++FjQCtkmrslOTVJ0xUu4LDC/Phcl
	 2PvwqgfhUGeIXZMp1uVNN7ym8OvexlX3Kstnvi9Q6uwB8fnd3zqRBKWkTtVC7G/ysf
	 0OMo0UnJ9A/CuA0tI2uoQQ+bA3UeNkYWZxFcronDPUVG08OEO7j5j1XvbD7VE7yALw
	 euC4yZ3h8IRCvMFN3AUcBhotCPFaP2iGZsPMYqQh/cCMfaVXcc3wHuaBR8EqQIjHVu
	 iqLQew3Jt/vr8f0UXbJ/yMide58MUqSEGmvf55aJBbNAMLranHQcCBKuf78XaCroPv
	 QmXyf6KIe9y/Q==
Message-ID: <sashiko-outbox-279585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 10/15] net: add F_OFD_SEAL_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-b4-ofd-seals-v3-10-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-10-93593b025d9b@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:17:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: accepted SCTP sockets bypass F_OFD_SEAL_ADDR via
  bindx/connectx
- [Medium] net: do_accept() does not propagate F_OFD_SEAL_IOCTL to
  accepted sockets
- [Medium] net: sock_sealed() races with smc_switch_to_fallback() on
  AF_SMC sockets
- [Low] net: lockless sk_state check in __sys_shutdown_sock() races with
  listen()
--

commit 71af70d099a840a3110c38dabdb420a65a2784e5
Author: Josef Bacik <josef@bacik.io>

net: add F_OFD_SEAL_ADDR

This commit adds the F_OFD_SEAL_ADDR seal for sockets to block bind(),
connect(), listen(), addressed sendmsg(), and shutdown() on listening
sockets with EPERM, and propagates the seal to accepted sockets in
do_accept().

> diff --git a/net/socket.c b/net/socket.c
> index 8691e9e83f4bf..ce15f75497498 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -671,6 +671,14 @@ static ssize_t sockfs_listxattr(struct dentry *dentr=
y, char *buffer,
>  	return used;
>  }
> =20
> +/* sock->file is NULL for the kernel's own sockets */
> +static bool sock_sealed(const struct socket *sock, unsigned int seals)
> +{
> +	const struct file *file =3D READ_ONCE(sock->file);
> +
> +	return file && file_sealed(file, seals);
> +}
> +

[Severity: Medium]
Can sock_sealed() race with smc_switch_to_fallback() on an AF_SMC socket
and bypass F_OFD_SEAL_ADDR?

smc_create_clcsk() allocates smc->clcsock via sock_create_kern() with
clcsock->file set to NULL.  On a sealed AF_SMC socket in SMC_INIT state,
send() with MSG_FASTOPEN and no msg_name triggers smc_switch_to_fallback(),
which updates clcsock->file and file->private_data with plain, unordered
stores:

CPU0                                CPU1
smc_sendmsg(..., MSG_FASTOPEN)
  smc_switch_to_fallback()
    clcsock->file =3D sk_socket->file
    file->private_data =3D clcsock
                                    __sys_connect()
                                      sock =3D sock_from_file(file)
                                      connect_socket(sock, ...)
                                        sock_sealed(sock, ...)
                                          READ_ONCE(sock->file) =3D=3D NULL
                                            <-- bypasses F_OFD_SEAL_ADDR

That is a data race on clcsock->file and file->private_data, and on weakly
ordered architectures CPU1 can see file->private_data =3D=3D clcsock while
READ_ONCE(clcsock->file) still returns NULL.  Checking file_sealed() on
the struct file held by the caller, or ordering the fallback switch with
release/acquire semantics, would avoid this.

[ ... ]

> @@ -2066,6 +2085,13 @@ struct file *do_accept(struct file *file, struct p=
roto_accept_arg *arg,
>  	if (err < 0)
>  		goto out_fd;
> =20
> +	/* Or it could be disconnected and connected to something else. */
> +	if (file_sealed(file, F_OFD_SEAL_ADDR)) {
> +		err =3D file_add_seals(newfile, F_OFD_SEAL_ADDR);
> +		if (err)
> +			goto out_fd;
> +	}
> +

[Severity: Medium]
Can an accepted SOCK_STREAM SCTP socket bypass F_OFD_SEAL_ADDR through
SCTP_SOCKOPT_BINDX_ADD/REM and SCTP_SOCKOPT_CONNECTX?

sctp_setsockopt_bindx() and __sctp_setsockopt_connectx() do not check
F_OFD_SEAL_ADDR.  A task handed a sealed SCTP listening socket can accept
a connection and still modify local address bindings with
SCTP_SOCKOPT_BINDX_ADD/REM.

If the incoming association closes before accept() runs,
sctp_sock_migrate() also leaves the accepted socket in SCTP_SS_CLOSED,
which lets __sctp_connect() open a new outbound connection to an arbitrary
peer via SCTP_SOCKOPT_CONNECTX (or SCTP_SOCKOPT_CONNECTX3).  Even if the
listener also restricts sockopts, do_accept() only propagates
F_OFD_SEAL_ADDR to newfile.

[Severity: Medium]
Should do_accept() also propagate F_OFD_SEAL_IOCTL to newfile?

Right now a task handed a listening socket sealed with F_OFD_SEAL_IOCTL
can call accept() to get a new socket in the same network namespace without
that seal.  The accepted fd can then invoke sock_ioctl() commands such as
dev_ioctl() and protocol ioctls on the listener's network namespace.

Since ioctl_sealed() already permits FIOCLEX, FIONCLEX, FIONBIO, and
FIONREAD, inheriting F_OFD_SEAL_IOCTL here would keep normal accepted
socket operations working.

[ ... ]

> @@ -2555,6 +2584,11 @@ int __sys_shutdown_sock(struct socket *sock, int h=
ow)
>  {
>  	int err;
> =20
> +	/* This would make the socket stop listening for everybody. */
> +	if (sock_sealed(sock, F_OFD_SEAL_ADDR) &&
> +	    READ_ONCE(sock->sk->sk_state) =3D=3D TCP_LISTEN)
> +		return -EPERM;
> +
>  	err =3D security_socket_shutdown(sock, how);
>  	if (!err)
>  		err =3D READ_ONCE(sock->ops)->shutdown(sock, how);

[Severity: Low]
Can this lockless sk_state check race with listen() and let a post-seal
shutdown() disconnect a listening socket?

__sys_shutdown_sock() checks sk_state before sock->ops->shutdown() takes
lock_sock(sk), so a shutdown() started after F_OFD_ADD_SEALS returns can
race with an in-flight listen():

CPU0                                CPU1
__sys_listen_socket()
  sock_sealed() =3D=3D false
  inet_listen()
    lock_sock(sk)
                                    file_add_seals(F_OFD_SEAL_ADDR)
                                    __sys_shutdown_sock()
                                      sock_sealed() =3D=3D true
                                      sk_state =3D=3D TCP_CLOSE
                                      inet_shutdown()
                                        lock_sock(sk)  /* waits */
    inet_sk_state_store(TCP_LISTEN)
    release_sock(sk)
                                        case TCP_LISTEN:
                                          disconnect()  <-- stops listener

Even when listen() finishes before F_OFD_ADD_SEALS, file_add_seals()
writes file->f_seals with WRITE_ONCE() and __sys_shutdown_sock() reads
file->f_seals and sk->sk_state with relaxed READ_ONCE() loads separated
only by a control dependency.  On weakly ordered architectures, a
concurrent shutdown() can see F_OFD_SEAL_ADDR with a stale TCP_CLOSE
state, pass this check, and then see TCP_LISTEN under lock_sock(sk).

Checking F_OFD_SEAL_ADDR under lock_sock(sk) when shutting down a
listening socket would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D10
