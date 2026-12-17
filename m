Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538919;
	b=ASeYg6TlAhPrQh/jd2INAW71pmDXEoRXv4vDvDmOeCCGMNYGkxy4rlrfV9sDUrlDNEx/
	 szgIlUWm6zNR3dA9oo0clpR9wbveZ1sUeJZZxePRoixxCSCcMcMhRpj5h3+zmKUatYD1a
	 /+RXQL3wvyj6Tb3jGh9yMS3XvILBjXoLsIVuVAuI50pCr0PMrR9hrl+X/iT8WKp70E6c4
	 tqF43SZnPEkiVH4TVCuZ3oif5ewwAzD3AkCBeoHuIulsi6plP8ad+tA+PhuZtjKbbhh0c
	 1Ha+PG07xHX6IXmCKara5QRMcWHJh/eeCizH+tYaPsr0QPZP/HndfQhsi7Yz8H7opNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4hiytRxG+0hrASux/Dvu7oY0qhjFsyI+ZwKPmUhOEps=;
	b=uFSFaa4BMxHiAjgSHV8LRIA98gfsz36UBnNoBknrzw1KVOgGn++s6vEg8gDR2GnD36gV
	 AiQiyGdP2LuP3y2D1d+dR7FqpINTYY4EqRDPWw4rBenV+NzvvkdzAR1a7VGi51e/HT7rq
	 4yFhrsfhbD9V5eChWJs7x8E4VgPI3ysh3j4v4z3s8MyktOQcDta6U5Et8U+4nZzRIOQNo
	 xzhW93UOUqj4D2dE9QlC+JCqEtF9NlXUXsB8dp6Qzq+aMGzEJQfThY6R8RjBvhnZwlikO
	 Muf0byYPV6RZUjOVVOqgKhpKmxEFfesLXLdUVAL0jnM7BKMUUD/iZ6VT5535zCjn4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPt1YLJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2746606A31D;
	Thu, 17 Dec 2026 20:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPt1YLJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFADD1F000DD;
	Thu, 17 Dec 2026 20:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538919;
	bh=4hiytRxG+0hrASux/Dvu7oY0qhjFsyI+ZwKPmUhOEps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BPt1YLJnU09R17gdH1euJ9p9yoAMjynJ8Wgvw3o8ak2exAdf6n1c/xTjWj5Wj1vAQ
	 /wWHVTGncODZibgewWaOfC1hHfPDnkRllqADme/m1VCHqVv23TXZE9QbPVNsaiQmWO
	 AJlYEF/ODaD+U4Mg5PeQaWJ8Ed/icNQVlKEP9+XTL+XcE/eO6R7V0Dz1iQExbXEVKG
	 ZVHUgpdoEs6SSl8mEj++lR6wDI4lBiubuVUiBD043VpG8NSL2Bm2OijNnrn5FbH5J8
	 DwtC08urgCh7jBRKfjHrbia4UyMZVEoNSrMxRBVn+o88FmgjB4/CaIKyDHgoCyugaO
	 lEMaxIs7Dp5tw==
Message-ID: <sashiko-outbox-276169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 09/15] net: add F_OFD_SEAL_ADDR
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
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jiri Slaby" <jirislaby@gmail.com>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-b4-ofd-seals-v2-9-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-9-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fs: ordering race between f_seals and FMODE_SEALED in
  file_add_seals()
- [Medium] net: __sys_shutdown_sock() TCP_LISTEN check misses non-TCP
  listening sockets
- [Medium] net: smc_switch_to_fallback() races with sock_sealed() on
  AF_SMC sockets
- [Low] net: lockless sk_state check in __sys_shutdown_sock() races with
  state changes
--

commit 86d6911d712e18d803840dd4a99ff3c1e6dd3997
Author: Josef Bacik <josef@bacik.io>

net: add F_OFD_SEAL_ADDR

This commit adds the F_OFD_SEAL_ADDR open file description seal for sockets
to block bind(), connect(), listen(), addressed sendmsg(), and shutdown() on
listening sockets, and propagates the seal to sockets returned by accept().

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> index cc26857873d8d..37e1ae22d6969 100644
> --- a/fs/ofd_seals.c
> +++ b/fs/ofd_seals.c
> @@ -26,11 +26,14 @@
>  				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
>  #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
>  				 F_OFD_SEAL_BENEATH)
> +#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
> =20
>  static unsigned int ofd_seals_known(const struct file *file)
>  {
>  	if (d_is_dir(file->f_path.dentry))
>  		return OFD_SEALS_DIR;
> +	if (S_ISSOCK(file_inode(file)->i_mode))
> +		return OFD_SEALS_SOCK;
>  	return OFD_SEALS_FILE;
>  }

[Severity: Medium]
Can a task observe F_OFD_SEAL_ADDR via F_OFD_GET_SEALS and still bypass the
seal on a subsequent socket operation?

In commit "fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS", file_add_seals()
writes file->f_seals before file_set_sealed() sets FMODE_SEALED in
file->f_mode, while ofd_seals_fcntl() returns READ_ONCE(file->f_seals)
without checking FMODE_SEALED or taking file->f_lock:

CPU0                               CPU1
file_add_seals(..., F_OFD_SEAL_ADDR)
  WRITE_ONCE(file->f_seals, ...)
                                   ofd_seals_fcntl(..., F_OFD_GET_SEALS)
                                     -> sees F_OFD_SEAL_ADDR
                                   connect_socket()
                                     file_sealed()
                                       READ_ONCE(file->f_mode)
                                       -> FMODE_SEALED is 0  <-- bypass
  file_set_sealed(file)

Separately, on weakly-ordered architectures, file_sealed() reads file->f_mo=
de
and file->f_seals with two relaxed READ_ONCE() loads and no read or acquire
barrier between them, so file->f_seals can be loaded speculatively before
file->f_mode.

Checking FMODE_SEALED in F_OFD_GET_SEALS and pairing release/acquire orderi=
ng
on file->f_mode with file_set_sealed() would close both windows.

[ ... ]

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
>  static int sockfs_setattr(const struct mnt_idmap *idmap,
>  			  struct dentry *dentry, struct iattr *iattr)
>  {

[Severity: Medium]
Can sock_sealed() race with smc_switch_to_fallback() and treat a sealed
AF_SMC socket as an unsealed kernel socket?

On an AF_SMC socket in SMC_INIT state, smc->clcsock starts with
clcsock->file =3D=3D NULL.  A holder can trigger smc_switch_to_fallback() v=
ia
send(fd, ..., MSG_FASTOPEN) with no msg_name, which stores clcsock->file and
then file->private_data =3D clcsock with plain stores and no release barrie=
r:

CPU0                                 CPU1
smc_sendmsg(..., MSG_FASTOPEN)
  smc_switch_to_fallback()
    clcsock->file =3D ...
    file->private_data =3D clcsock
                                     __sys_connect_file()
                                       sock_from_file() -> clcsock
                                       connect_socket()
                                         sock_sealed(clcsock, ...)
                                           READ_ONCE(sock->file) =3D=3D NULL
                                             <-- F_OFD_SEAL_ADDR bypassed

The plain store to clcsock->file concurrent with READ_ONCE(sock->file) is a
data race on any architecture, and without release/acquire ordering between
clcsock->file and file->private_data, a weakly-ordered CPU can observe
clcsock->file =3D=3D NULL and bypass F_OFD_SEAL_ADDR.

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

[Severity: Medium]
Does checking sk_state =3D=3D TCP_LISTEN miss listening sockets in address
families that define their own sk_state values?

AF_BLUETOOTH sockets (RFCOMM, L2CAP, SCO, ISO) use BT_LISTEN (4) and AF_RXR=
PC
uses RXRPC_SERVER_LISTENING (5) rather than TCP_LISTEN (10).  Calling
shutdown() on a sealed listening socket in those families bypasses this che=
ck
and runs handlers such as rfcomm_sock_shutdown() or rxrpc_shutdown(), which
tear down the listener for all holders of the open file description.

[Severity: Low]
Can the lockless sk_state check here race with a concurrent listen() or
protocol state update?

Because __sys_shutdown_sock() checks sock_sealed() and sk_state without
holding lock_sock(sk), a shutdown() issued after sealing can still disconne=
ct
a socket whose listen() started before the seal was added:

CPU0                     CPU1                   CPU2
__sys_listen_socket()
  sock_sealed() -> false
                         file_add_seals(...)
                                                __sys_shutdown_sock()
                                                  sock_sealed() -> true
                                                  sk_state =3D=3D TCP_CLOSE
                                                  inet_shutdown()
  inet_listen()                                     lock_sock(sk) (blocks)
    lock_sock(sk)
    sk_state =3D TCP_LISTEN
    release_sock(sk)
                                                    (acquires lock)
                                                    disconnect()  <-- bypass

On weakly-ordered architectures, the relaxed READ_ONCE() loads in
file_sealed() and __sys_shutdown_sock() can also observe the seal while
reading a stale TCP_CLOSE even when listen() completed before sealing.

In addition, protocols such as SCTP (via inet_sk_set_state()) update
sk->sk_state with plain unmarked stores under the socket lock, creating a
data race with the unlocked READ_ONCE(sock->sk->sk_state).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D9
