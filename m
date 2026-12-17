Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538922;
	b=Vl5fqnf6jVtrOEa1vzkCnRGyK/i0LhLc8GSwReQRAM7BLJLP17u6L8TYPK+7OWn7xrUd
	 ul9/km3mfIR7EkQ73uPQMV87gnfUkJQylSjlRPSChmWeiChhtxcogV0XP919jZgFwxJgk
	 vqzyYjzoY/IPF9B/hdVL1KMtESOn0XszUhsY06A9AVxpFrLz0a1GS3FDBWouxfyTNb+FE
	 9ORVKAYGjGCaBwv5eM58vtaVAZ/Cx8fVjCQGgufcFh6eST17s0OEdUTSr3fUko8PPDqLL
	 OmcMpUBzk/FamRwGbKvo75ad8cguWRhRJQ1HstumQnNOI6U1z1cpCbqy6ufjfb/x+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qH+fKMPt0uf3BGURHVX4VqB0vDRdSRFM+qzzDMLZgyg=;
	b=zlgJwwNjIdsDsUuNH6YSL8W0A1Ot4Gcqbi2jZhZdWPFM59B4u52k5NiTgxCW5AUdrYJv
	 VFRhTZU9eYbcGBjztSB53vXFMhDbsY8Znw0Z2JGtyQXd6fTMAKTJcWwhx/VOObHebynDw
	 3IEuy9fOXVbx7dxLQKD4Q5vVBsf0upcMS47RWAMCVlFyYViku/zWQQXl2Gd5usC1m8h/S
	 rVKfHI1rSby7dnmAX+0ZIHjtf2qp86kZ7t+v/lGkxwMU+EVswo6YlUkD+SWBRd8VMi3gX
	 o2qDEsuPe5Y37RVV4jrB58OVbPgRNGwYipzvlSkg37yqFJGQTaHhUrg50JxVrWLxnVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNSfF9EX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A71606A31D;
	Thu, 17 Dec 2026 20:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNSfF9EX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C5C1F000DA;
	Thu, 17 Dec 2026 20:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538922;
	bh=qH+fKMPt0uf3BGURHVX4VqB0vDRdSRFM+qzzDMLZgyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dNSfF9EXM1bYUvuucw0XglsN+Dtj7b+NKzW5aMP6Re/+TgEJJjioKLk7/uBKqjFTP
	 V8gtn6msTOnx+AJRtsL1vNzd4DX24Q6mUdefRT3+mxAIqQ2ErckzYtDaKhZbTlQwhm
	 1xzmGEhqLYJuKwq3iXyOpF5hx3ENp5ipqRHuVARrhNKZVyXeuBzAHItZWIrxUKe2wU
	 jrOFqLQu/ag4QFArE19hmGJD68g2Eu8ZG2duA+Lct0eimjHWFwQx4U1mYh7xLYs0Wv
	 zEomeK3ayCTll6sIpBaGFVyr6h7TgeKei3wipIlU/gG4NFRJ7of2UOvsLJF8fMT2xb
	 ETPcahqedvANw==
Message-ID: <sashiko-outbox-276170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 10/15] net: add F_OFD_SEAL_SOCKOPT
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
In-Reply-To: <20261216-b4-ofd-seals-v2-10-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-10-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fs: f_seals published before FMODE_SEALED in file_add_seals()
- [Medium] net: cgroup BPF can bypass F_OFD_SEAL_SOCKOPT via
  SO_DEVMEM_DONTNEED
- [Low] net: SIOCGSTAMP ioctls mutate SOCK_TIMESTAMP despite
  F_OFD_SEAL_SOCKOPT
--

commit ee339bd6ec4e5cd12d904d011f258bd37333217b
Author: Josef Bacik <josef@bacik.io>

net: add F_OFD_SEAL_SOCKOPT

This commit adds the F_OFD_SEAL_SOCKOPT open file seal for sockets, blocking
setsockopt() (except SO_DEVMEM_DONTNEED), non-peer control messages,
MSG_DONTROUTE, socket UID changes, and SOL_SCTP getsockopt().

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> index 37e1ae22d6969..0c6a730df6cc5 100644
> --- a/fs/ofd_seals.c
> +++ b/fs/ofd_seals.c
> @@ -26,7 +26,8 @@
>  				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
>  #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
>  				 F_OFD_SEAL_BENEATH)
> -#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
> +#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR | \
> +				 F_OFD_SEAL_SOCKOPT)

[Severity: Medium]
Can file_add_seals() expose F_OFD_SEAL_SOCKOPT to F_OFD_GET_SEALS before
file_sealed() starts enforcing it?

file_add_seals() writes file->f_seals before calling file_set_sealed() to
set FMODE_SEALED in file->f_mode.  ofd_seals_fcntl() reads file->f_seals
directly without checking FMODE_SEALED, while file_sealed() short-circuits
to false when FMODE_SEALED is clear:

CPU0                             CPU1
file_add_seals()
  WRITE_ONCE(file->f_seals, ...)
                                 ofd_seals_fcntl(F_OFD_GET_SEALS)
                                   READ_ONCE(file->f_seals)
                                 do_sock_setsockopt()
                                   file_sealed()
                                     FMODE_SEALED is 0  <-- seal bypassed
  file_set_sealed(file)

A task relying on F_OFD_GET_SEALS to confirm sealing can observe
F_OFD_SEAL_SOCKOPT while a subsequent setsockopt() still succeeds.

Setting FMODE_SEALED before writing file->f_seals, paired with acquire
ordering or a FMODE_SEALED check in F_OFD_GET_SEALS, would close this
window.

[ ... ]

> diff --git a/net/socket.c b/net/socket.c
> index ce15f75497498..0799b50288368 100644
> --- a/net/socket.c
> +++ b/net/socket.c

[ ... ]

> @@ -2406,6 +2419,11 @@ int do_sock_setsockopt(struct socket *sock, bool c=
ompat, int level,
>  	if (optlen < 0)
>  		return -EINVAL;
> =20
> +	/* SO_DEVMEM_DONTNEED only returns what a receive took. */
> +	if (sock_sealed(sock, F_OFD_SEAL_SOCKOPT) &&
> +	    !(level =3D=3D SOL_SOCKET && optname =3D=3D SO_DEVMEM_DONTNEED))
> +		return -EPERM;
> +
>  	err =3D security_socket_setsockopt(sock, level, optname);
>  	if (err)
>  		goto out_put;

[Severity: Medium]
Can a cgroup BPF setsockopt program bypass F_OFD_SEAL_SOCKOPT through the
SO_DEVMEM_DONTNEED exemption?

When a non-compat caller invokes setsockopt(SOL_SOCKET, SO_DEVMEM_DONTNEED)
on a sealed socket, do_sock_setsockopt() proceeds to
BPF_CGROUP_RUN_PROG_SETSOCKOPT().

A BPF_CGROUP_SETSOCKOPT program can rewrite level and optname (exported
back by __cgroup_bpf_run_filter_setsockopt()) or call bpf_setsockopt()
directly, applying arbitrary socket options because do_sock_setsockopt()
dispatches the rewritten option without re-checking the seal.

Skipping BPF_CGROUP_RUN_PROG_SETSOCKOPT() on sealed sockets would prevent
this bypass.

[Severity: Low]
Should sock_ioctl() also check F_OFD_SEAL_SOCKOPT for the SIOCGSTAMP*
ioctls?

When F_OFD_SEAL_SOCKOPT is set without F_OFD_SEAL_IOCTL, SIOCGSTAMP_OLD
reaches sock_gettstamp(), which calls sock_enable_timestamp(sk,
SOCK_TIMESTAMP).  That permanently sets SOCK_TIMESTAMP on sk->sk_flags and
enables net_enable_timestamp() for all holders of the socket.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D10
