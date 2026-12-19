Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693440;
	b=mHIY2f9rUM9ZNcTLHz7UNLW0CLQfruDTMWiEZFw0vIGpk4MDRGWvKRN6idTQqMxxaGXP
	 1ZuiFomfFuk3wDYwxmH6vPX85Qu9b/W3h3wb0RzVakOQ4kpihDxjqJBJGmVuzQeQaHfnG
	 qIgcKDBOsTfMZZBi0bDXzB+zjhX0I3jEWwlmqMOxaVfhSjqoBsNIaoU2rPDW9YSKnkTEi
	 ln/DzPYcR957Dq1RqvhUgyvj9HFOMQrjYTRnf0W58cKoQGBneVyHJYtiMd7+9gzcFeoh3
	 vWy7sbmf9HU7e9/Y5cxsaU2NeL8v/AjAyaBVljGYe8AAnx394AZmOoFJDCoB6ce+CHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jAw6dwmBN2z78xcffUUXicfojJa4FwNFhK3tGz4UkpQ=;
	b=0EIOLAPWQk0OF4I/5GEXve74qzAJoheuTVawMwG/MLRlcoxodMfk9hbQlG+b69V3jMMZ
	 2u3E0XPfIFYQ1rrHt2OD6UvYr2LuncAw27/6MiM7wlC/XbpAQNEjD44BHXmD/fjbDJlSL
	 /XZdStTCQcN12aUbkGpcYkoY2BedQ/q0HiMIyMCf1cEVPGmLCXeDeitlVassCnCvnDCUw
	 G9Kz1Qy30EHxmpq9lovl129vcmoW/nWIdsSiILG5Ibu+NE22Kpkb/LEWCB9gnHehNQv4z
	 FxYatJ4RDQ71tiA9nz9EkdTjXEDZLjfgDwbSJC6+URJGxQX0A5HmNUHa0GiuzZBzrrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuQo5VpJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F7C606A32F;
	Sat, 19 Dec 2026 15:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuQo5VpJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5647F1F000DE;
	Sat, 19 Dec 2026 15:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693439;
	bh=jAw6dwmBN2z78xcffUUXicfojJa4FwNFhK3tGz4UkpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuQo5VpJb5b/ts9W7HQjqVZjI73A88LZhbo4tniVyN3LWXdKXqqDe55vWw5HLKqt7
	 1T5iKrVtC0AjLdZPw3BmOkeee31WUdOUhjYjWoCJEU9ADCdF2zQbPFWYFk4gL2amy7
	 /DG4kMOmw82eKF8+S8XyNPiX1hY864IhXxgxO3CNIremAhTBpTSLpJKk/N2YhcLUiM
	 hYE2Y/7isE0ukaRHFWDPybqxbWEcjUZCDCo4yxULlLOEz0MoiYamr39nO9hTwc8GgZ
	 KCPuHi64wvMSBQx+ES/R4ivp2DqTWJXbJYlboZk+EBg7zc0brWuA7AxAqqDr4H/igN
	 g7WK5dymVAclw==
Message-ID: <sashiko-outbox-279586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 11/15] net: add F_OFD_SEAL_SOCKOPT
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
In-Reply-To: <20261218-b4-ofd-seals-v3-11-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-11-93593b025d9b@bacik.io>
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
Date: Sat, 19 Dec 2026 15:17:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: cgroup BPF can bypass F_OFD_SEAL_SOCKOPT via
  SO_DEVMEM_DONTNEED
- [Medium] net: sock_sealed_cmsg() lets short or SCM_* cmsgs mutate
  AF_ALG state
- [Low] net: SIOCGSTAMP ioctls mutate SOCK_TIMESTAMP despite
  F_OFD_SEAL_SOCKOPT
--

commit f3e4f1867756339ce74effc306d7ce95c1da0a1c
Author: Josef Bacik <josef@bacik.io>

net: add F_OFD_SEAL_SOCKOPT

This commit adds the F_OFD_SEAL_SOCKOPT seal to block setsockopt() (except
SO_DEVMEM_DONTNEED), SOL_SCTP getsockopt(), socket UID changes, MSG_DONTROU=
TE,
and most sendmsg() control messages.

> diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
> index 2f68942bfc8f0..2d3f7022c1777 100644
> --- a/include/uapi/linux/fcntl.h
> +++ b/include/uapi/linux/fcntl.h
> @@ -104,6 +104,7 @@ struct delegation {
>  #define F_OFD_SEAL_IOCTL	0x0008	/* prevent most ioctls */
>  #define F_OFD_SEAL_BENEATH	0x0010	/* prevent leaving the directory */
>  #define F_OFD_SEAL_ADDR		0x0020	/* prevent bind() and connect() */
> +#define F_OFD_SEAL_SOCKOPT	0x0040	/* prevent setsockopt() */

[Severity: Low]
Should sock_ioctl() and compat_sock_ioctl_trans() also check
F_OFD_SEAL_SOCKOPT for the SIOCGSTAMP* ioctls?

When F_OFD_SEAL_SOCKOPT is applied without F_OFD_SEAL_IOCTL, those ioctls
call ops->gettstamp(), where sock_gettstamp() permanently sets SOCK_TIMESTA=
MP
on sk->sk_flags and enables global RX timestamping via
net_enable_timestamp() for all holders of the socket.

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
Can a BPF_CGROUP_SETSOCKOPT program bypass F_OFD_SEAL_SOCKOPT through this
SO_DEVMEM_DONTNEED exemption?

For non-compat calls, BPF_CGROUP_RUN_PROG_SETSOCKOPT() runs after this chec=
k.
An attached cgroup BPF program can rewrite ctx->level and ctx->optname, whi=
ch
__cgroup_bpf_run_filter_setsockopt() exports back to do_sock_setsockopt() a=
nd
dispatches without re-checking the seal, or call bpf_setsockopt() on sock->=
sk.

Skipping BPF_CGROUP_RUN_PROG_SETSOCKOPT() when F_OFD_SEAL_SOCKOPT is set
would prevent both.

[ ... ]

> @@ -2693,6 +2715,26 @@ static int copy_msghdr_from_user(struct msghdr *km=
sg,
>  	return err < 0 ? err : 0;
>  }
> =20
> +/*
> + * Control data is mostly options for one message, so F_OFD_SEAL_SOCKOPT=
 only
> + * allows what is passed on to the peer.
> + */
> +static int sock_sealed_cmsg(struct msghdr *msg)
> +{
> +	struct cmsghdr *cmsg;
> +
> +	for_each_cmsghdr(cmsg, msg) {
> +		if (!CMSG_OK(msg, cmsg))
> +			return -EINVAL;
> +		if (cmsg->cmsg_level =3D=3D SOL_SOCKET &&
> +		    (cmsg->cmsg_type =3D=3D SCM_RIGHTS ||
> +		     cmsg->cmsg_type =3D=3D SCM_CREDENTIALS))
> +			continue;
> +		return -EPERM;
> +	}
> +	return 0;
> +}
> +
>  static int ____sys_sendmsg(struct socket *sock, struct msghdr *msg_sys,
>  			   unsigned int flags, struct used_address *used_address,
>  			   unsigned int allowed_msghdr_flags)
> @@ -2732,6 +2774,11 @@ static int ____sys_sendmsg(struct socket *sock, st=
ruct msghdr *msg_sys,
>  		msg_sys->msg_control =3D ctl_buf;
>  		msg_sys->msg_control_is_user =3D false;
>  	}
> +	if (ctl_len && sock_sealed(sock, F_OFD_SEAL_SOCKOPT)) {
> +		err =3D sock_sealed_cmsg(msg_sys);
> +		if (err)
> +			goto out_freectl;
> +	}

[Severity: Medium]
Can short msg_controllen or SCM_RIGHTS/SCM_CREDENTIALS cmsgs still mutate
AF_ALG socket state despite F_OFD_SEAL_SOCKOPT?

When 0 < msg_controllen < sizeof(struct cmsghdr), for_each_cmsghdr() runs
zero iterations and sock_sealed_cmsg() returns 0 while leaving
msg_sys->msg_controllen non-zero.  Passing SCM_RIGHTS or SCM_CREDENTIALS on=
 a
non-AF_UNIX socket also returns 0.

In crypto/af_alg.c, af_alg_sendmsg() checks msg->msg_controllen, runs
af_alg_cmsg_send() on a zeroed af_alg_control struct, and ignores non-SOL_A=
LG
cmsgs.  Because ALG_OP_DECRYPT is 0, this flips ctx->enc to false and zeroes
ctx->aead_assoclen for all holders of an AF_ALG skcipher or AEAD socket.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D11
