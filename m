Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538914;
	b=4sW5qTS7WAwtQ6Ps86Fh9eIFd65u/v++hqjSRVKibm6ijAoXB+Af2M6gjXTSkd4B79D5
	 wTKJStbrWcDE6BINDhaUk3x/rqFZEac43rZrphmKJcGlehoepj/5Xl5yIRXqbfSB2i2Nd
	 m+keX3ewKmgdB1aTeiVpTI537cR8h2+XQCNf8OaAZylxWW0yhkaVHU/ldJI0ZacOAIFAj
	 8ycfBF4PzpysuqkJXXBHw5iyBkxkQqRqSReM9VG3Nr16UnCis90uG25pg93Mgpfp0qcpa
	 UKDdc3gv9QWlTlVbZ/gPEZlEE1QFW0gx+xZyTBfqG7uHnhfzDsMWQmd7jykKvad3j+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HdObcZ7JcBn2kbL6UerGGPwJRXXTfdQj+0/rfHY2hgE=;
	b=YEudTl8tAK2afuY7oUSmE7lq2vj63zbXuVU4vljd2hvdJCvS1uFPsCPe4klRpinmp3np
	 VYS/+RiEmB9npvM5+FKPcMiIG0J02BEtgMmgkDOElKkAER4nre3bjHn2Jl3fYMuAJ3id2
	 Awm1TViPACfCv6lssmANiRnnz3VTv2JCgNIj05pWHZmwBlzBvacyjSzbrGiU1H+qZnF95
	 SQCiG++BsyjM2bCEHfy/6q9k4dLc+nPSY3d/j64BJ/Jn9ndkElGluqAit3kUqY6O5bOPl
	 a7qfdnbXpuMqyCkCHe/d3/rACYT6NJfKNq0ok+byW4DrXGJhkfPA4GeBKohv2cyVcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocPEpHJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017D9606A31D;
	Thu, 17 Dec 2026 20:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocPEpHJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F55F1F000D9;
	Thu, 17 Dec 2026 20:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538913;
	bh=HdObcZ7JcBn2kbL6UerGGPwJRXXTfdQj+0/rfHY2hgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ocPEpHJxxVUHRsm/yDNgsHJW9bpytyrzhRaZNYs8BUeaIKkrXFSa6ljRRh4zABXb7
	 MOwCFXBSXWZl43xr3P0qCxtNNFkCGdJGKbh0X8pTok2oDu6bZGiKjijBY5lv5Wkhc8
	 z64WWUAkXjSNEFsD0JRYJ2hHj8sRI+iWivhkAADJxmEn5sGB5uRNclY/HArLrufy7D
	 rXzThCgR2b8JQ3ELU5bUUv0ixK2kC9ziatjHQkRUDdxKW5M5YyJ1a2kRUQganW0j2Z
	 XwXkCbtUmTfSQ59YVDR4qNzJw6AT07yC5q5ClfWyRV3EgaQFqmf77r+EldcIOHI+uL
	 jbVndL3s8OE3g==
Message-ID: <sashiko-outbox-276165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 05/15] fs: add F_OFD_SEAL_META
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
In-Reply-To: <20261216-b4-ofd-seals-v2-5-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-5-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs: race and missing barrier between file_add_seals() and
  file_sealed()
- [Medium] fs: pipe_ioctl() missing F_OFD_SEAL_META check for
  watch_queue ioctls
--

commit 3d1f1448c14bc65d93e4bc6332e4360cf387e79e
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_META

This commit adds the F_OFD_SEAL_META open file description seal to prevent
inode metadata modifications through the sealed file descriptor, including
chmod, chown, xattrs, timestamps, file attributes, leases, delegations,
write streams, and pipe sizing.

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index 7a693a6e6366f..06daf9dde1ff4 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -474,15 +474,20 @@ static bool fcntl_sealed(struct file *filp, unsigne=
d int cmd, unsigned long arg)
[ ... ]
>  	case F_NOTIFY:
>  		return (arg & ~DN_MULTISHOT) &&
>  		       file_sealed(filp, F_OFD_SEAL_FLAGS);
> +	case F_ADD_SEALS:	/* the seals of a memfd are on its inode */
> +	case F_SETPIPE_SZ:
> +	case F_SET_RW_HINT:
> +		return file_sealed(filp, F_OFD_SEAL_META);
>  	default:
>  		return false;
>  	}

[Severity: Medium]
Should pipe_ioctl() also check file_sealed(filp, F_OFD_SEAL_META) for
IOC_WATCH_QUEUE_SET_SIZE and IOC_WATCH_QUEUE_SET_FILTER?

Notification pipes created with pipe2(..., O_NOTIFICATION_PIPE) accept
F_OFD_SEAL_META via OFD_SEALS_FILE, but pipe_set_size() rejects them with
-EBUSY.  Instead, ring sizing and filter updates go through pipe_ioctl()
into watch_queue_set_size() and watch_queue_set_filter(), neither of which
checks F_OFD_SEAL_META.

Without a check in pipe_ioctl(), a holder of a notification pipe fd sealed
with F_OFD_SEAL_META can still resize the shared pipe ring (updating
pipe->max_usage and pipe->nr_accounted) or overwrite
pipe->watch_queue->filter via ioctl().

[ ... ]

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> index 096ffc1e46a22..275bbe6f3ed73 100644
> --- a/fs/ofd_seals.c
> +++ b/fs/ofd_seals.c
> @@ -17,7 +17,8 @@
>  #include <linux/spinlock.h>
>  #include <linux/user_namespace.h>
> =20
> -#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS)
> +#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
> +				 F_OFD_SEAL_META)

[Severity: Medium]
Can file_add_seals() expose newly added seals to F_OFD_GET_SEALS before
file_sealed() starts enforcing them?

In fs/ofd_seals.c:file_add_seals(), file->f_seals is updated before
file_set_sealed() sets FMODE_SEALED in file->f_mode, while
ofd_seals_fcntl() reads file->f_seals directly without checking
FMODE_SEALED.  When adding the first seal to an open file (such as
F_OFD_SEAL_META), another thread can observe the seal as active and still
succeed with a sealed operation:

CPU0                           CPU1
file_add_seals()
  WRITE_ONCE(file->f_seals,
             ...)
                               ofd_seals_fcntl(F_OFD_GET_SEALS)
                                 READ_ONCE(file->f_seals) -> sees seal
                               vfs_fchmod()
                                 file_sealed()
                                   file->f_mode lacks FMODE_SEALED
                                   returns false  <-- seal bypassed
  file_set_sealed(file)

Separately, include/linux/ofd_seals.h:file_sealed() loads file->f_mode and
file->f_seals with plain READ_ONCE() calls without a read barrier, so on
weakly-ordered architectures it can observe FMODE_SEALED set with a stale
zero file->f_seals.

Gating F_OFD_GET_SEALS on FMODE_SEALED and adding smp_rmb() after
observing FMODE_SEALED in both file_sealed() and F_OFD_GET_SEALS (or
setting FMODE_SEALED before publishing file->f_seals with acquire/release
ordering) would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D5
