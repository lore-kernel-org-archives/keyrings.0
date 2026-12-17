Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538915;
	b=dQG+Pd2RRyYPg1XxsOThUG3PUPYHHhP3Qk61xx/IryufsfS1FUbkPfmliBAbapjMg7cs
	 0VZayvqkwOYLeZj6VgaykO7qxB6hWbGBa7u8E1yV1adwemUNECtYXgPNEF+erH7E50H7m
	 U2OL/WzIET5dBIUKE/U4fCyixdURNdIRPQxekaFftO2YlhLKEcwj6ZvHHENDSafs13lxk
	 tSqaFBNNEJXPr8P5c1S1J7qnXgdLkzU/xX2y3Cc2OfdDk7xkAY8068uXLFja5ssXA2GIc
	 f7mLpxL0dv7FMsE43bf72meBpLAi1Y2Bp6W/BjtMBzHaxGAJF80U43IUVp9GC3sqtUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rNYu4lKvMgVXwCTIxQzn9Gdz/yroV3KHaj/svNSsQFI=;
	b=cxH1yrt2kshW3gYTRW5Tfr4moNZQtWRtrSM6xTaETS6t5JDFeUQctL6elErYSq713wkR
	 KsH+ZdaGq8qiB9MYOpmgeNpdIK1pL6C+eph+5vkKrLR3WhLSYjGJk9KBSdmE+PT+xhJTc
	 Ws6qTtS0aZJOf19g6oz2gozZSnY2UFDVD0IUnlhhWwv9POmzn8/hboymwVXjeLk+jsVfM
	 wmblYXssGCfntFwdVTaFpqJ2QZbHutGG/0rTaHhnPkTqePSbwESUMUPn4ancNusDDFRHT
	 WvvHudOCWS0ABMZpC/MRB9ZSsKT/V3ufeu67OJH3XY8No1RYc2W9CH2zW9Jjnl3jcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vxa8VOO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE598606A31D;
	Thu, 17 Dec 2026 20:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vxa8VOO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555D11F000DE;
	Thu, 17 Dec 2026 20:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538915;
	bh=rNYu4lKvMgVXwCTIxQzn9Gdz/yroV3KHaj/svNSsQFI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vxa8VOO0v1jo+dKqBr6Ra2qXqmo8tZVtpbuVBJTHcOpStdic5tswZrP7dQNXdomNn
	 2kfDO6SvyOAIyB/2dhWJaU37unCpL6Hk3NzlAntP66lX2CiEdfjgqaGA3abdwApBX6
	 GRPV1S8lVbffo9uffDZOFAFRe6S6yxhgl13Uev0d1cK0S+9S5g6tnKrqNsctkqkbrA
	 edFXl0x5SlYciV17ah19qR8NF0Q3Rcf2K86/DuFvzsOrdfI1X+VFBRHcAZ+cqjY/VV
	 cLslkN8m5GmWipAnq8omkJAfrcwdLs79nb5rkiSi2v50SKiz1RRgDa/swl8Obhh+r1
	 1pOs9byCZDP6g==
Message-ID: <sashiko-outbox-276166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 06/15] fs: add F_OFD_SEAL_IOCTL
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
In-Reply-To: <20261216-b4-ofd-seals-v2-6-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-6-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs: race between file_add_seals(), F_OFD_GET_SEALS, and
  file_sealed()
--

commit b31a36d6694f0b4e4b2169fa557d968a79dbbad1
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_IOCTL

This commit adds the F_OFD_SEAL_IOCTL open file description seal to reject
most ioctl() calls and non-socket IORING_OP_URING_CMD requests with EPERM,
while still allowing a small set of harmless ioctls.

> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index b3a9eee7f1d73..95b29f8e41a0f 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c
[ ... ]
> @@ -590,6 +592,48 @@ static int do_vfs_ioctl(struct file *filp, unsigned =
int fd,
>  	return -ENOIOCTLCMD;
>  }
> =20
> +/*
> + * F_OFD_SEAL_IOCTL only allows what is known to be harmless, so that it=
 also
> + * covers the commands that somebody adds later.
> + */
> +static int ioctl_sealed(const struct file *filp, unsigned int cmd)
> +{
> +	const struct inode *inode;
> +
> +	if (!file_sealed(filp, F_OFD_SEAL_IOCTL))
> +		return 0;

[Severity: Medium]
Can ioctl_sealed() bypass F_OFD_SEAL_IOCTL even after F_OFD_GET_SEALS
reports the seal as set?

In fs/ofd_seals.c, file_add_seals() writes file->f_seals before calling
file_set_sealed() to set FMODE_SEALED in file->f_mode.  Because
ofd_seals_fcntl() handles F_OFD_GET_SEALS with an unlocked READ_ONCE() of
file->f_seals without checking FMODE_SEALED, a concurrent task sharing the
open file description can see the seal set while file_sealed() still
short-circuits to false:

CPU0                              CPU1
file_add_seals()
  WRITE_ONCE(file->f_seals, ...)
                                  ofd_seals_fcntl(F_OFD_GET_SEALS)
                                    READ_ONCE(file->f_seals) -> sealed
                                  ioctl() -> ioctl_sealed()
                                    file_sealed()
                                      READ_ONCE(file->f_mode) <-- bypass
  file_set_sealed(file)

The same race applies to the new file_sealed() check in io_uring_cmd().

On weakly-ordered architectures, file_sealed() also loads file->f_mode and
file->f_seals with plain READ_ONCE() separated only by &&.  Without a read
or acquire barrier between those loads, the CPU can speculatively load a
stale zero from file->f_seals before observing FMODE_SEALED, bypassing the
seal.

Pairing an acquire/read barrier in file_sealed() with the store order in
file_add_seals(), and having F_OFD_GET_SEALS check FMODE_SEALED (or take
file->f_lock), would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D6
