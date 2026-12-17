Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538912;
	b=W+Kx1GuGke9RwF/wjqspMve7cjLCAHcOhnziLkcOzOKgS87/KYfWpvD7IPb7lFeip8OE
	 kfcrCIMTQoSgREIsThCB5FaXCaMxAwpajqrBQ0RhUIqz52C8kOoA5qY4RtZuS78Armczz
	 wV+OYxIkeu5DIAZKOT2RtV/PjDaBMqPfCmw7TEf+OC5aLgdesJ7iiCCiplI/j9n3mM3f8
	 qCyUMbprsfebU6zkamEt6wVbTox2ZZ7EmDGwigj7lGSPyMPv3mhNiBNfrP566Y0NnHPY6
	 pKusk9TMlRANmIfOu+mTiYEKQr0tHSJe9bKwK3nyvWb+EkJ17k9F2LL9gNyVMFRE8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KH2aZGdgU42m5MIADX1BFN3dPfbv4oh+UIXa12EIAwI=;
	b=SoL05Wk3r7XEZHNdM81h5B4m6szbj3uI2Sn/MwISRetCKIzwPicjjG3C8s21ibfIfWUi
	 9c16WqKF0GN/75c9V/LcdfJfOTZb+VV5Dd2rcAFVjrhYyGS2isZ1jGk9HlCbINPedJuML
	 tNVoUSCn6IwHwoBn6mbujtes9UMz+FI2Wcgx67jZAHjXJBz6FTjVcwG6OD21yG2/+I5z1
	 o65XX32FdLitJ7ny8zbmC4XuK8fAmxcnzVdzv7SKSw5zr8WXxVe/g9s9Lzt3LBYia2jty
	 c6CiPFH8far9rWoOE1BYpJb69WQPWkVid4oyyEC6ruxuo67bcboQy+BhkDMO4EMfa2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eflRt3RL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33686606A31D;
	Thu, 17 Dec 2026 20:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eflRt3RL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 986DD1F000DA;
	Thu, 17 Dec 2026 20:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538911;
	bh=KH2aZGdgU42m5MIADX1BFN3dPfbv4oh+UIXa12EIAwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eflRt3RLVEwkbzsl6DkZrrXUTuWMwFepDP7+zZLeTK7HmDFAtYA7eH3UCCZweI9+7
	 OXBL4HLM1h7dO6VVKPEfrP0iRJYKh4fStUJ21CVGK/m6metKoAS2pNrqYFI1JkAK/Y
	 NKF+unuz36cfuk8rNFqJkn9LrGEn1FEJVAF7CNdz8KJTIhjXrCT69jTmf3GxzXKWzm
	 lKGwPZpN6EQotpbSn+6zpc1DgAzmiaVxV6ezv0NldCJinbdGQbJwjBtJ1zMQcRk3EY
	 qlJu15xDSAyQA3vlW2IMYD9uAn+csvvNPIzdtcEvVIo2Oa2SPNS1noxQRLkuioeiw/
	 yTXnuvyPB+31w==
Message-ID: <sashiko-outbox-276164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 04/15] fs: add F_OFD_SEAL_FLAGS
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
In-Reply-To: <20261216-b4-ofd-seals-v2-4-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-4-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fs/coda: coda_open() ignores F_OFD_SEAL_FLAGS on
  host_file->f_flags
- [Medium] fs: visibility inversion and missing read barrier in
  file_sealed()
- [Medium] fs: RWF_NOAPPEND bypasses F_OFD_SEAL_FLAGS in
  kiocb_set_rw_flags()
- [Low] autofs: callers discard -EPERM returned by autofs_check_pipe()
--

commit a32b6561eccc0be64fc85b24efad2305fe59749b
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_FLAGS

This commit adds the F_OFD_SEAL_FLAGS open file description seal to prevent
changes to file status flags (other than O_NONBLOCK) and file ownership,
including via F_SETFL, F_SETOWN, F_SETSIG, leases, delegations, dnotify,
FIOASYNC, socket ioctls, and autofs pipe setup.

> diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
> index 7729a876545d3..2c453340db11f 100644
> --- a/fs/autofs/autofs_i.h
> +++ b/fs/autofs/autofs_i.h

[ ... ]

> @@ -229,6 +230,9 @@ static inline int autofs_check_pipe(struct file *pipe)
>  		return -EINVAL;
>  	if (!S_ISFIFO(file_inode(pipe)->i_mode))
>  		return -EINVAL;
> +	/* autofs_set_packet_pipe_flags() turns on O_DIRECT */
> +	if (file_sealed(pipe, F_OFD_SEAL_FLAGS) && !(pipe->f_flags & O_DIRECT))
> +		return -EPERM;
>  	return 0;
>  }

[Severity: Low]
Will userspace ever see -EPERM from autofs_check_pipe()?

Both callers discard the error code returned here: autofs_parse_fd() in
fs/autofs/inode.c always returns -EBADF when autofs_check_pipe() fails,
and autofs_dev_ioctl_setpipefd() in fs/autofs/dev-ioctl.c always returns
-EPIPE when autofs_prepare_pipe() fails.  Passing -EPERM through while
keeping -EBADF / -EPIPE for the other checks would match the seal
contract.

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index 35f4808993cbe..7a693a6e6366f 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -455,6 +455,39 @@ static int f_owner_sig(struct file *filp, int signum=
, bool setsig)
>  	return ret;
>  }
> =20
> +/* Does a seal on the open file forbid this command? */
> +static bool fcntl_sealed(struct file *filp, unsigned int cmd, unsigned l=
ong arg)
> +{
> +	unsigned int flags =3D arg, mask;
> +
> +	switch (cmd) {
> +	case F_SETFL:
> +		if (!file_sealed(filp, F_OFD_SEAL_FLAGS))
> +			return false;
> +		mask =3D SETFL_MASK & ~(O_NONBLOCK | O_NDELAY);
> +		/* setfl() ignores FASYNC for files without ->fasync */
> +		if (filp->f_op->fasync)
> +			mask |=3D FASYNC;
> +		return (flags ^ READ_ONCE(filp->f_flags)) & mask;

[Severity: Medium]
Can a caller bypass O_APPEND on a file sealed with F_OFD_SEAL_FLAGS by
passing RWF_NOAPPEND to pwritev2()?

In include/linux/fs.h, kiocb_set_rw_flags() clears IOCB_APPEND for
RWF_NOAPPEND after checking only IS_APPEND(file_inode(ki->ki_filp)),
without checking file_sealed(ki->ki_filp, F_OFD_SEAL_FLAGS):

include/linux/fs.h:kiocb_set_rw_flags() {
    ...
	if ((flags & RWF_NOAPPEND) && (ki->ki_flags & IOCB_APPEND)) {
		if (IS_APPEND(file_inode(ki->ki_filp)))
			return -EPERM;
		ki->ki_flags &=3D ~IOCB_APPEND;
	}
    ...
}

An unprivileged holder of an O_APPEND file sealed with F_OFD_SEAL_FLAGS
can therefore overwrite arbitrary offsets on individual writes via
pwritev2(), even though clearing O_APPEND via F_SETFL is blocked.

[ ... ]

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> index df20ebc14767c..096ffc1e46a22 100644
> --- a/fs/ofd_seals.c
> +++ b/fs/ofd_seals.c
> @@ -17,7 +17,7 @@
>  #include <linux/spinlock.h>
>  #include <linux/user_namespace.h>
> =20
> -#define OFD_SEALS_FILE		F_OFD_SEAL_REOPEN
> +#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS)

[Severity: Medium]
Can F_OFD_GET_SEALS report newly added seals before file_sealed() enforces
them?

In fs/ofd_seals.c, file_add_seals() updates file->f_seals before setting
FMODE_SEALED via file_set_sealed(), while F_OFD_GET_SEALS returns
READ_ONCE(file->f_seals) without checking FMODE_SEALED or taking
file->f_lock:

CPU0                              CPU1
file_add_seals()
  WRITE_ONCE(file->f_seals, ...)
                                  ofd_seals_fcntl(F_OFD_GET_SEALS)
                                    READ_ONCE(file->f_seals)
                                    /* sees new seals */
                                  do_fcntl(F_SETFL)
                                    file_sealed()
                                      READ_ONCE(file->f_mode)
                                      /* FMODE_SEALED still 0 */
                                      <-- bypasses seal check
  file_set_sealed(file)

Separately, file_sealed() in include/linux/ofd_seals.h has no read barrier
between loading file->f_mode and loading file->f_seals, so on weakly
ordered architectures file->f_seals can be loaded before FMODE_SEALED is
observed and miss the new seals.  Adding smp_rmb() inside the
FMODE_SEALED branch of file_sealed() and gating F_OFD_GET_SEALS on
FMODE_SEALED (with the same barrier, or under file->f_lock) would close
both windows.

> diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
> index 76cff3053a164..40efe4c45fe4c 100644
> --- a/include/uapi/linux/fcntl.h
> +++ b/include/uapi/linux/fcntl.h
> @@ -99,6 +99,7 @@ struct delegation {
>  #define F_OFD_GET_SEALS		(F_LINUX_SPECIFIC_BASE + 18)
> =20
>  #define F_OFD_SEAL_REOPEN	0x0002	/* prevent opening the file again */
> +#define F_OFD_SEAL_FLAGS	0x0004	/* prevent changes of the file flags */

[Severity: Medium]
Should coda_open() in fs/coda/file.c also reject a host_file sealed with
F_OFD_SEAL_FLAGS?

Like autofs_check_pipe(), Coda takes a userspace-supplied file descriptor
(resolved via fget() in coda_psdev_write() and returned by venus_open())
and mutates its flags in coda_open():

fs/coda/file.c:coda_open() {
    ...
	host_file->f_flags |=3D coda_file->f_flags & (O_APPEND | O_SYNC);
    ...
}

When a user opens a Coda file with O_APPEND or O_SYNC, coda_open() turns
those bits on in host_file->f_flags even if host_file carries
F_OFD_SEAL_FLAGS.  Rejecting a sealed host_file with -EPERM (after
fput()) whenever O_APPEND or O_SYNC would be added would keep the seal
enforced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D4
