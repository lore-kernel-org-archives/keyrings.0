Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693436;
	b=vuW332RY1j52ZNn9zsuktCKwEtdwcfyu0PVZJcRvrpwsb8atYQUbPw7kNwkiScWkEado
	 jd053Z3wYxaHqUxNBj0Bt6bP5LjCtf6L5TTAaO/ZqdlK4tIVhTpOSmayOpDiY1lFRKDec
	 fvXKIJ4wwsiYiTuZZ5mmnt6CQYuCBMwZoUeMAxHoyCwYCjVqkidOCxIZAUCVJs7GyapFm
	 N61t/wbCkTkMiqDf/r9Mh97X2S/OtNLW04FbUpbLQi3XnPrNdMogyAS+TWeIZPWPhwYt7
	 yCzDKHmGMKyIVe+XaCySM7t6NYv2vRXhWKqz40P+nAcdcadG7VmWBh/TAgAMF2CA28g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jTNq+ul0tc3Z7LAAFGDvdwAclmaM9DBfXsdcMuiYPzk=;
	b=HM7WRpqYY2sDYJND/PV9vcuuBYTOI2clV62r6lfB3b7duiQihiFnb+LJrVxCwHPsLo9d
	 2JuLlfheCjvW725emIVwUScazA3JYMvuug6N+4i7H0oeLqsZq893Acf4Ds8D63ubXxWmi
	 gkcQA9s7zKotGAr/YLG65VNe7AP9JdUz9XPcbKFwuSNrbPuRQld7pGl+wXfQtdxKMbiM9
	 GatrLyaccqoXCEmiRaMoyxwSIOxyknn2hN6LKfKXRLND2w65lw4JcrszvnZCLBaZ/p8iZ
	 GZuhBLhtv2pSsQ5pQ73NMu1lIrjaku5EAhjQjUJAN5sFunNW4GZm6TFWUzz8HBbBrIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMVBx8Y6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5749F606A32F;
	Sat, 19 Dec 2026 15:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMVBx8Y6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5DCE1F008B3;
	Sat, 19 Dec 2026 15:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693436;
	bh=jTNq+ul0tc3Z7LAAFGDvdwAclmaM9DBfXsdcMuiYPzk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hMVBx8Y6wng5Mr41pe8gfKloIHxyoLf9Vd11b5ZsurDGONqygqSoW3ozSAFQ87sR3
	 DaGOFcXujbfGrzY6tpap0bWwkHTGBJly5j9JBUmOoaqVVZHsjZft/Bvz5mKop19PDH
	 Agx0Bt7T/T5N+lfPSFZ0392oiC3EjH77qpT7hAIEnDtJv7c9K4qrWpBEM6Y1ksdRfq
	 cQyqgaTK4ME/7XX3AIjtprMXi8UXkDnWtAJTw+I2SZ7MFnWUEZ9VQyMs717vEW+CLv
	 FbrAN8vbBql3H6afuB1K33d1/hhLg5AQsFOBnYNM35oqLf8qH3fwCiNSMyy4Gf31yW
	 7Ajaq96RvmqbA==
Message-ID: <sashiko-outbox-279584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 09/15] fs: add F_OFD_SEAL_BENEATH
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
In-Reply-To: <20261218-b4-ofd-seals-v3-9-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-9-93593b025d9b@bacik.io>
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
Date: Sat, 19 Dec 2026 15:17:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fs: unsealed non-dir fds beneath F_OFD_SEAL_BENEATH bypass
  mount syscalls
--

commit 08423b8cef30d041b04df34d5279362e4f7fcd65
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_BENEATH

This commit adds the F_OFD_SEAL_BENEATH open file description seal to keep
lookups starting from a sealed directory beneath it, propagate seals to
subdirectories opened through it, and block path-escaping and mount
operations on the sealed directory.

> diff --git a/fs/namei.c b/fs/namei.c
> index 0648a707b89f6..493d83ab02d62 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c

[ ... ]

> @@ -2742,6 +2780,17 @@ static int link_path_walk(const char *name, struct=
 nameidata *nd)
>  	}
>  }
> =20
> +/*
> + * A directory that is opened through one with F_OFD_SEAL_BENEATH gets t=
he same
> + * seals, or openat(fd, ".") would get rid of them.
> + */
> +static int nd_inherit_seals(const struct nameidata *nd, struct file *fil=
e)
> +{
> +	if (likely(!nd->start_seals) || !d_is_dir(file->f_path.dentry))
> +		return 0;
> +	return file_add_seals(file, nd->start_seals);
> +}
> +
>  /* must be paired with terminate_walk() */
>  static const char *path_init(struct nameidata *nd, unsigned flags)
>  {

[ ... ]

> @@ -2838,6 +2888,17 @@ static const char *path_init(struct nameidata *nd,=
 unsigned flags)
>  		if (!*s)
>  			nd_lands_on_file(fd_file(f));
> =20
> +		if (unlikely(file_sealed(fd_file(f), F_OFD_SEAL_BENEATH))) {
> +			if (flags & LOOKUP_UNSEALED)
> +				return ERR_PTR(-EPERM);
> +			nd->start_seals =3D READ_ONCE(fd_file(f)->f_seals);
> +			if (!(flags & LOOKUP_IS_SCOPED)) {
> +				nd->state |=3D ND_SEAL_SCOPED;
> +				nd->flags |=3D LOOKUP_BENEATH;
> +				flags |=3D LOOKUP_BENEATH;
> +			}
> +		}
> +
>  		nd->path =3D fd_file(f)->f_path;
>  		if (flags & LOOKUP_RCU) {
>  			nd->inode =3D nd->path.dentry->d_inode;

[Severity: High]
Can an unsealed regular file opened beneath an F_OFD_SEAL_BENEATH directory
bypass LOOKUP_UNSEALED and drop MOUNT_ATTR_RDONLY on a detached read-only
mount?

nd_inherit_seals() skips non-directories, so openat(sealed_dfd, "file",
O_PATH) returns an unsealed fd on the same vfsmount.  In a new user and
mount namespace, open_tree_attr(file_fd, "", AT_EMPTY_PATH |
OPEN_TREE_CLONE, ...) passes LOOKUP_UNSEALED because file_fd is unsealed.

For a detached mount from fsmount(..., MOUNT_ATTR_RDONLY), ns->seq_origin is
0 and MNT_LOCK_READONLY is unset.  check_anonymous_mnt() therefore allows
cloning the file mount and do_mount_setattr() clears MNT_READONLY, letting
the task reopen the file O_RDWR for writing.

The same unsealed file fd also bypasses move_mount()'s F_OFD_SEAL_BENEATH
check on to_dfd, allowing overmounts inside the shared detached mount.  If a
bind-mounted regular file exists beneath a sealed directory, opening it
similarly bypasses LOOKUP_UNSEALED in mount_setattr() and fspick() directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D9
