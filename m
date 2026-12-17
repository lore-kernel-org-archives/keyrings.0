Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538917;
	b=h0zdZxEASd0UU/bcYUsTPXE/tgeekmA0xfN7EAX/yT1Aa0UjqRFDUbb1y4pOxtYyhn/3
	 e0QrDsIjAsBpwH2pVyZ5BflmjZOZbeR+JQfi1gVEeQgsIxV7+efQPM2/ZHlgpmZrTMGpG
	 S73kH2Nf1Lva6tHlxVoNa5uxodDy+3bAfgZNG4E1zgg9WlBa6y5iKFhn4TpciUdPsqhdz
	 b4uAUJsm6K77KuUuvCjG0RyOIpDYLi1etf+Kc/V6lICMzpKXgQR+Vaau+hJwI+VHmaOp9
	 Dm+DV3ZI0QaST8wmysT1rKRCFw0+U8hzEKYKPdQOjNbyihBqRJeCjSU9629Gu8xfWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+S5VlnaKAFhLQi2Spyb3n+0mlBMUW2VQIVjw1xo6ups=;
	b=B9LQH4zlv5VKLAvP3/eFucwNIgACEAY2J1sVpHVOEtDbLxzOghrrWhyNqhTEh/tooNAC
	 s+89iOIAHWr1DnvEe7eXakGJFwMhyRvvIeiUaudlNe+qE/Z68biQLD0cDuaYoLFrRP2tF
	 04Z5uBsvJhohqJvL5dJoLfseSZLZYwhUfM2dUx7DZdghGgAoC1SkM4qvisxzSSJuQxhdJ
	 Lw0RccEYlUQ7pDSBM5i38+lRVqU2imJMNmaf867lJ+b4v/EfuEkrrqVuxHJRQ+2lCCNlQ
	 mkK34Z3YG5VS6c9quEcrFWGlvCdC3bMwMBsQIenll7+jF9W7U3g72L4iF6AK0gpBdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0rA1jm8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D226A606A31D;
	Thu, 17 Dec 2026 20:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0rA1jm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371F81F000D9;
	Thu, 17 Dec 2026 20:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538917;
	bh=+S5VlnaKAFhLQi2Spyb3n+0mlBMUW2VQIVjw1xo6ups=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e0rA1jm8wMQk5PPGWJWMKdx22L0oWHop7j/hz7nl3D8Lf11HTruPmw0qWROam3ifW
	 ctdU8bFFw2mcQ+fyHPT2uxq1UBxtgSgNO5PUgMdGTw3yNzkwYSJ3ce8oqmmts0uRn/
	 C6UQ9wQB3lWjeohWwUYhkEtgShFDVdmDfaUH4jHiX1YsNG9GnOEjRpwtxcOm7kuWNO
	 G2bqdGyCVu5/AO/Khrsm949aNlIktQrDxDdRk6Wzr/TnIXX+u7+2eY8WJM5VAx2/ha
	 twK+PkSIrYctp1T8Li7wcdnvqLmfHcthr0pYCtydwO3eH9uoeayyDVQh5iggmYlNke
	 dovwsZ96unSlA==
Message-ID: <sashiko-outbox-276168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 08/15] fs: add F_OFD_SEAL_BENEATH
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
In-Reply-To: <20261216-b4-ofd-seals-v2-8-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-8-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:55 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fs: fspick() omits LOOKUP_UNSEALED allowing sealed dirfd sb
  reconfigure
- [Medium] fs: unsealed non-dir fds beneath F_OFD_SEAL_BENEATH bypass
  mount/fh checks
- [Medium] fs: dotdot_raced() leaves m_seq/r_seq stale causing repeated
  path_is_under()
- [Medium] fs: race and missing read barrier in file_add_seals() and
  file_sealed()
--

commit 0ce4f8c2be39e34792a2299bab77d3061b7a4645
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_BENEATH

This commit adds F_OFD_SEAL_BENEATH to restrict path lookups starting from a
sealed directory fd so they cannot escape beneath it, propagating the seal
to opened subdirectories and rejecting operations that turn the fd into an
unsealed path or mount.

> diff --git a/fs/namei.c b/fs/namei.c
> index 81af41d36e220..23b1bc7589e3f 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c

[ ... ]

> @@ -2292,6 +2304,23 @@ static struct dentry *follow_dotdot(struct nameida=
ta *nd)
>  	return dget(nd->path.dentry);
>  }
> =20
> +/*
> + * A rename or a mount raced with "..", which may have led above nd->roo=
t.
> + * Callers of openat2() asked for a scoped lookup and have to retry.  Bu=
t if the
> + * lookup is scoped because of F_OFD_SEAL_BENEATH, the caller does not e=
xpect
> + * -EAGAIN, so check where the walk is.
> + */
> +static const char *dotdot_raced(struct nameidata *nd)
> +{
> +	if (!(nd->state & ND_SEAL_SCOPED))
> +		return ERR_PTR(-EAGAIN);
> +	if (nd->flags & LOOKUP_RCU)
> +		return ERR_PTR(-ECHILD);
> +	if (!path_is_under(&nd->path, &nd->root))
> +		return ERR_PTR(-EXDEV);
> +	return NULL;
> +}
> +
>  static const char *handle_dots(struct nameidata *nd, enum last_type type)
>  {
>  	if (type =3D=3D LAST_DOTDOT) {
> @@ -2322,9 +2351,9 @@ static const char *handle_dots(struct nameidata *nd=
, enum last_type type)
>  			 */
>  			smp_rmb();
>  			if (__read_seqcount_retry(&mount_lock.seqcount, nd->m_seq))
> -				return ERR_PTR(-EAGAIN);
> +				return dotdot_raced(nd);
>  			if (__read_seqcount_retry(&rename_lock.seqcount, nd->r_seq))
> -				return ERR_PTR(-EAGAIN);
> +				return dotdot_raced(nd);
>  		}
>  	}
>  	return NULL;

[Severity: Medium]
Does dotdot_raced() leave nd->m_seq and nd->r_seq stale after path_is_under=
()
succeeds?

Both sequence counters are sampled once in path_init() and never refreshed
during a ref-walk.  Once any unrelated rename or mount occurs anywhere on t=
he
system, __read_seqcount_retry() stays true for every remaining ".." compone=
nt
in the path (and across nested symlinks), unconditionally invoking
path_is_under() on each one.

On the same mount this turns ".." traversal into repeated O(depth)
d_ancestor() walks in is_subdir() (falling back to exclusive rename_lock
under contention), and across submounts it acquires the global exclusive
mount_lock on every ".." component.  Sampling fresh m_seq and r_seq with
smp_rmb() before path_is_under() and storing them into nd on success would
avoid repeating the check unless another race occurs.

[ ... ]

> @@ -2742,6 +2771,17 @@ static int link_path_walk(const char *name, struct=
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

[Severity: Medium]
Does leaving non-directory files unsealed here allow a task with only an
F_OFD_SEAL_BENEATH directory fd to bypass the open_by_handle_at() and mount
syscall checks?

Opening a regular file beneath the sealed directory returns an unsealed fd
on the same vfsmount.  With CAP_DAC_READ_SEARCH (or CAP_SYS_ADMIN over
sb->s_user_ns together with CAP_DAC_READ_SEARCH in current_user_ns()),
passing that file fd to open_by_handle_at() passes get_path_anchor() and
may_decode_fh() without HANDLE_CHECK_SUBTREE, allowing the caller to reopen
the sealed directory itself or an ancestor without seals.

Similarly, an O_PATH fd opened on a file beneath the sealed directory
bypasses the F_OFD_SEAL_BENEATH check in move_mount() with
MOVE_MOUNT_T_EMPTY_PATH to overmount it, and opening a file bind-mount
beneath the sealed directory yields an unsealed fd that bypasses
LOOKUP_UNSEALED in mount_setattr() and open_tree().

> diff --git a/fs/namespace.c b/fs/namespace.c
> index aa51ee0e68618..f62a70b9c2271 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -5512,7 +5516,8 @@ SYSCALL_DEFINE5(mount_setattr, int, dfd, const char=
 __user *, path,
>  	int err;
>  	struct path target;
>  	struct mount_kattr kattr;
> -	unsigned int lookup_flags =3D LOOKUP_AUTOMOUNT | LOOKUP_FOLLOW;
> +	unsigned int lookup_flags =3D LOOKUP_AUTOMOUNT | LOOKUP_FOLLOW |
> +				    LOOKUP_UNSEALED;

[Severity: Medium]
Should fspick() in fs/fsopen.c also set LOOKUP_UNSEALED in its lookup_flags?

fspick() initializes lookup_flags to LOOKUP_FOLLOW | LOOKUP_AUTOMOUNT witho=
ut
LOOKUP_UNSEALED before calling filename_lookup().  If a sealed directory fd
points to a mount root (including a detached mount) or contains a submount,=
 a
caller with CAP_SYS_ADMIN over its mount namespace and sb->s_user_ns (such =
as
a userns-owned tmpfs or overlayfs) can use fspick() and
fsconfig(FSCONFIG_CMD_RECONFIGURE) to remount a read-only superblock
read-write or change its mount options.

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> index b652e6d0ade56..cc26857873d8d 100644
> --- a/fs/ofd_seals.c
> +++ b/fs/ofd_seals.c

[ ... ]

> @@ -58,10 +61,10 @@ int file_add_seals(struct file *file, unsigned int se=
als)
> =20
>  	/*
>  	 * Opening the file again gives an open file without seals, so the other
> -	 * seals need F_OFD_SEAL_REOPEN.
> +	 * seals need F_OFD_SEAL_REOPEN, or F_OFD_SEAL_BENEATH for a directory.
>  	 */
>  	if (seals)
> -		seals |=3D F_OFD_SEAL_REOPEN & known;
> +		seals |=3D (F_OFD_SEAL_REOPEN | F_OFD_SEAL_BENEATH) & known;
> =20
>  	guard(spinlock)(&file->f_lock);
>  	WRITE_ONCE(file->f_seals, file->f_seals | seals);

[Severity: Medium]
Can a seal already reported by F_OFD_GET_SEALS be missed by file_sealed()
during the first file_add_seals() call?

file_add_seals() writes file->f_seals before calling file_set_sealed(file),
while ofd_seals_fcntl(F_OFD_GET_SEALS) reads file->f_seals directly without
checking FMODE_SEALED or taking file->f_lock:

CPU0                              CPU1
file_add_seals()
  WRITE_ONCE(file->f_seals, ...)
                                  ofd_seals_fcntl(F_OFD_GET_SEALS)
                                    READ_ONCE(file->f_seals)
                                  openat(fd, ...)
                                    file_sealed()
                                      f_mode & FMODE_SEALED =3D=3D 0 <-- by=
pass
  file_set_sealed(file)

Separately, on weakly ordered architectures, file_sealed() in
include/linux/ofd_seals.h reads file->f_mode & FMODE_SEALED and then
file->f_seals & seals with no smp_rmb() or smp_load_acquire() between them.
Because a control dependency does not order two loads, a CPU can read
file->f_seals as 0 before observing FMODE_SEALED, bypassing enforcement even
after file_set_sealed() runs.

Adding an smp_rmb() after observing FMODE_SEALED in file_sealed() and gating
F_OFD_GET_SEALS on FMODE_SEALED (or file->f_lock) would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D8
