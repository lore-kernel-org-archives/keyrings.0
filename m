Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538906;
	b=J/NzxSYrYUK9rPJ3CDCTNfIlFFBuhmi4CTBEYuLX4b+uJiBWXiM5Shv08zs2AnuLGniz
	 M1aPk4hPcaTEg3A5lpwtLBcGnPxVWpzNcclNq8giXj/UlQ4CJd385HA1ncpEZRhSmbB6K
	 XrBFB/XSCkb0a5EMtCdPUOeibZN2RVw1xust6olFus/c+Ra5O90BcWCxD+IV4ODA4NQ5y
	 m8u+S3JOU+DkQH0nstAKIR5aEN1Q+xgVFmvpkKPGvqhKn+XOkyWCOd/YieQscVy1Jj8kz
	 KpDbxG9osSq9u3SBb1kxUw1cm0rlWGiBPWc95XIJo9lJoZfblpC112n8YSLde0Nq1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rnS2QOWwPbXFw3Xkw826XJa1D6fvcCFgSXslT9V9SHY=;
	b=nzTwOf9bpwIyqOy7nEwyWes26FadCsFEUV1Up7ed/6t/20sZWkE8QzM26XBHr606yd5R
	 sWCyPdn0rxWCmyo4NIN3uS8xPRoxeiduQ5MWl/0rGnR0TEWkzvI9/po6DnDPF3Qvw7SmE
	 Q3+MDeosqMb3iOZJ4Czlgq0HsFb5L4rGsST7rVE3Fmwq58P/dwHyWH54LjqwohjDTZGM9
	 dRQKoGY6uZlZSSmpt2ulYTjTVF0sdBsd1qDVdX9+yp9K2L1nq21zBd0dnCafQrc+ZXSZL
	 fvv9atPLx7hZP+MlIsrvvKNcbHCZhsGtEQKGYIASCdWBr82faHiWxP01s40ikffOcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n52NSBFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123CD606A31D;
	Thu, 17 Dec 2026 20:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n52NSBFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589A41F000D9;
	Thu, 17 Dec 2026 20:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538905;
	bh=rnS2QOWwPbXFw3Xkw826XJa1D6fvcCFgSXslT9V9SHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n52NSBFjzWJZggpik5Lbk/r3gxGkBPvl8VB4QnZFLPn54vjmY1E3N5wqyJc5NOtnY
	 94lfTGiyvTbluUmvp7gsvof7Bu2qmK7wi5xSuCROhJpx7fQ+RB1jbynZ6Su7KaKAZ6
	 jI+RdF9czZfJaiLaQyprPzEUudrgOr4N56oXecG5WU15fGbLGe5yJUU+aaedUMIOHo
	 54fXUhkxXEfOoxZrHjyxJ1WxTFb+1+zLqhPJFt3JwSbRc93VsZiZjEvopU+cop8Fps
	 rFMQTxuLg2t3Lv/Et3egaORFMSnVByzYc2nvmQnCCiXhQxD/7SJUcUXetyLcI1qTpN
	 2wLRGBQrLa0aw==
Message-ID: <sashiko-outbox-276162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 02/15] fs: add F_OFD_ADD_SEALS and
 F_OFD_GET_SEALS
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
In-Reply-To: <20261216-b4-ofd-seals-v2-2-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-2-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] security: missing SELinux and Smack file_fcntl() checks for
  OFD seals
- [Medium] fs: seal publication race and missing read barrier in
  file_sealed()
- [Medium] fs: ofd_seals_may_add() allows sealing across execve() and
  privilege drops
- [Medium] fs: false sharing and extra cacheline fetch for f_seals on
  cacheline 3
--

commit 72918682bd927229b08f8da9c6e4d62341d1f610
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS

This commit adds the F_OFD_ADD_SEALS and F_OFD_GET_SEALS fcntl commands
and the underlying struct file fields and helpers for open file
description seals.

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index d83c3f929bc61..35f4808993cbe 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
[ ... ]
> @@ -558,6 +559,10 @@ static long do_fcntl(int fd, unsigned int cmd, unsig=
ned long arg,
>  	case F_GET_SEALS:
>  		err =3D memfd_fcntl(filp, cmd, argi);
>  		break;
> +	case F_OFD_ADD_SEALS:
> +	case F_OFD_GET_SEALS:
> +		err =3D ofd_seals_fcntl(filp, cmd, argi);
> +		break;
>  	case F_GET_RW_HINT:
>  		err =3D fcntl_get_rw_hint(filp, arg);
>  		break;

[Severity: Medium]
Should selinux_file_fcntl() and smack_file_fcntl() mediate F_OFD_ADD_SEALS
and F_OFD_GET_SEALS?

In security/selinux/hooks.c, selinux_file_fcntl() calls
file_has_perm(cred, file, 0) for open-file-description commands like F_SETFL
and F_GETFL, but omits F_OFD_ADD_SEALS and F_OFD_GET_SEALS and returns 0.  A
confined domain whose fd:use permission was revoked after a domain transiti=
on
such as setcon() (which preserves process_cookie) can still query and
permanently add seals to the shared struct file.

Similarly, smack_file_fcntl() in security/smack/smack_lsm.c checks MAY_WRITE
for F_SETOWN and F_SETSIG before mutating shared struct file state, but fal=
ls
into default and returns 0 for F_OFD_ADD_SEALS, allowing seals to be added =
on
an O_RDONLY or O_PATH descriptor without MAY_WRITE access to the inode.

[ ... ]

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> new file mode 100644
> index 0000000000000..51e012838bf1b
> --- /dev/null
> +++ b/fs/ofd_seals.c
> @@ -0,0 +1,86 @@
[ ... ]
> +int file_add_seals(struct file *file, unsigned int seals)
> +{
> +	unsigned int known =3D ofd_seals_known(file);
> +
> +	if (seals & ~known)
> +		return -EINVAL;
> +
> +	guard(spinlock)(&file->f_lock);
> +	WRITE_ONCE(file->f_seals, file->f_seals | seals);
> +	if (seals)
> +		file_set_sealed(file);
> +	return 0;
> +}

[Severity: Medium]
Can a sealed operation bypass a seal that F_OFD_GET_SEALS already reported
as active?

CPU0                              CPU1
file_add_seals(file, S)
  WRITE_ONCE(file->f_seals, S)
                                  ofd_seals_fcntl(..., F_OFD_GET_SEALS)
                                    READ_ONCE(file->f_seals) -> S
                                  ...
                                  file_sealed(file, S)
                                    READ_ONCE(file->f_mode) & FMODE_SEALED
                                      -> 0  <-- seal bypassed
  file_set_sealed(file)

file_add_seals() writes file->f_seals before file_set_sealed() sets
FMODE_SEALED, while F_OFD_GET_SEALS reads file->f_seals without file->f_lock
or checking FMODE_SEALED.  If CPU0 is interrupted or preempted between those
two writes, CPU1 can observe the seal via F_OFD_GET_SEALS and then execute a
sealed operation that short-circuits to false in file_sealed().

On weakly-ordered architectures, file_sealed() also lacks an acquire or
smp_rmb() barrier between reading file->f_mode and file->f_seals, so the lo=
ad
of file->f_seals can be reordered ahead of FMODE_SEALED and still read 0.

Setting FMODE_SEALED before publishing file->f_seals with release/acquire
ordering (or taking file->f_lock in F_OFD_GET_SEALS) and adding a read
barrier in file_sealed() would close both windows.

> +
> +/*
> + * A seal binds everybody who holds the file, so a task that was only ha=
nded
> + * the file must not be able to add one.
> + */
> +static bool ofd_seals_may_add(const struct file *file)
> +{
> +	const struct cred *opener =3D file->f_cred;
> +
> +	return current_cred()->process_cookie =3D=3D opener->process_cookie ||
> +	       ns_capable(opener->user_ns, CAP_SYS_ADMIN);
> +}

[Severity: Medium]
Is process_cookie equality safe across a privilege drop and execve()?

copy_creds() only allocates a new process_cookie on non-CLONE_THREAD fork or
clone, while prepare_creds() and prepare_exec_creds() copy process_cookie
unchanged across setresuid(), capset(), unshare(CLONE_NEWUSER), and execve(=
).

If a privileged launcher opens and shares a descriptor with another
privileged process, then drops privileges and calls execve() without forkin=
g,
the untrusted binary still matches opener->process_cookie and can permanent=
ly
seal the shared file against its privileged holders.

[ ... ]

> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 0b638cb096e51..a007f31b85752 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
[ ... ]
> @@ -1296,6 +1298,7 @@ struct file {
>  		freeptr_t		f_freeptr;
>  	};
>  	file_ref_t			f_ref;
> +	unsigned int			f_seals;
>  	/* --- cacheline 3 boundary (192 bytes) --- */
>  } __randomize_layout
>    __attribute__((aligned(4)));	/* lest something weird decides that 2 is=
 OK */

[Severity: Medium]
Does placing f_seals on cacheline 3 next to f_ref and f_ra cause false
sharing for sealed files?

Commit e249056c91a2 ("fs: place f_ref to 3rd cache line in struct file to
resolve false sharing") moved f_ref to cacheline 3 specifically to keep hot
reads off the cacheline dirtied by f_ref updates, moving cold f_owner into
cacheline 1 to fill the space.  With f_seals on cacheline 3, every
file_sealed() check on a sealed file in hot paths like path lookup or sendm=
sg
must fetch cacheline 3 and contend with concurrent f_ref and f_ra updates.

Swapping cold f_owner back to cacheline 3 and placing f_seals in cacheline 1
keeps struct file at 184 bytes, avoids the extra cacheline fetch and false
sharing for sealed files, and removes the need for FMODE_SEALED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D2
