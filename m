Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538924;
	b=CkKwubPBR5N4UDh50WiujF+LaLn81zHGy3YlXGXwDrdN6XcfSsQaeOLNn7z2n4b0jEAM
	 qNb8Tf7Fc/xn+3vEevDo/enGQa8GYLpJG7xz5wvKBk2WMeRIPjCAi1HrjUQk0sq7yvs8R
	 P6SN9WuJKu6rAW9ahrO3se5DdjrQEwK9ddMaIUeVGDedpBfxKiyqqI3E/3z2Ic0jfl8uX
	 gJzaBOAeozhZEymjHBQX5Uvt3siII6Rej7VESO4FqyjBkw10F2ROvug8VAO0oiuRpNfJ5
	 cgom6N5OrX7f3SvzR72WdTcyeP6KXdhZsLTx6OlglPG8X5QNBxhYuJWzlY5CgxlSjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wOBmNAHpY+YIi+AJlIL3V8LHr2eOX0z1WqIUkUgmIsg=;
	b=uYYZ843kIamVXk6sFhqruEK6jpIMq8CWlRLVV2Jf1SBcRAeQiubay72ZyQbLVcSe7XPY
	 B+0Xvhgpjyp95+UOPT7qTj0kSPLBzJ3ON1Q2DvNd+PoX/zDpUIpxSO8fIQSD0Qsn9V0L9
	 732IUzEVv9US8gBV5ZBwm6eHvbNZq1Sr+0itTxeW//RTLtzQ8rtymd3qDpxnLXZ6PF9bK
	 NXm6C8VldgHwP1Fpz4CfqAEac2zJxDMwaM9nlgOc40Im7fn03L2iQbP2qidAc2ohiCR+x
	 25weXbEFiei0aB8NwZR9CD+qcSznSMcrbDH997OLebtFbuXFPwZF3f+JGerp1ioak3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FmZ+Z2Q/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B15606A31D;
	Thu, 17 Dec 2026 20:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmZ+Z2Q/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF7FB1F000DC;
	Thu, 17 Dec 2026 20:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538924;
	bh=wOBmNAHpY+YIi+AJlIL3V8LHr2eOX0z1WqIUkUgmIsg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FmZ+Z2Q/TOp1/XfQfujLPKUGazWt9w7LxxG0PClqFmOzYcc/pPDBSnGcs8x5wev7Z
	 /oHUxzlkHFvTpQfXQH5UfmT6rL+AA0k6IJfEYOZsrLNfgn4wRFIYssLUPSLX6VNvQN
	 Nn12s5NiBXNTRYzBpxmdey2p+h2G7FxQNh/Fd6Yi4pU8PYbctGLU3Mp9wpVmBt2g+z
	 shus+6ArHAKv6/KvPsM8UUNetiBfIPbT48Frf8L8+1YP//eeO4VlzDGfH4jw8+d1C2
	 jMSl5DCPjrdWLvGsfCg4lcX4O0vlHulUcDwlS8nV8APEk2VNDeXDTaEEplcA7AIgMn
	 dJ7tCp+qvXN5g==
Message-ID: <sashiko-outbox-276171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 11/15] fs: add F_OFD_SEAL_ALL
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
In-Reply-To: <20261216-b4-ofd-seals-v2-11-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-11-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:22:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs: F_OFD_GET_SEALS can observe seals before
  file_set_sealed() sets FMODE_SEALED
--

commit 84882841c2ead2b05e5513d91b2ff2e53885d031
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_ALL

This commit adds the F_OFD_SEAL_ALL flag so callers can apply all seals
supported for a given file type via F_OFD_ADD_SEALS.

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> index 0c6a730df6cc5..ec7a189327c98 100644
> --- a/fs/ofd_seals.c
> +++ b/fs/ofd_seals.c
> @@ -60,6 +60,8 @@ int file_add_seals(struct file *file, unsigned int seal=
s)
>  {
>  	unsigned int known =3D ofd_seals_known(file);
>
> +	if (seals & F_OFD_SEAL_ALL)
> +		seals =3D (seals & ~F_OFD_SEAL_ALL) | known;
>  	if (seals & ~known)
>  		return -EINVAL;

[Severity: Medium]
Can F_OFD_GET_SEALS report seals as active before file_sealed() enforces
them?

In file_add_seals(), WRITE_ONCE(file->f_seals, ...) runs before
file_set_sealed(file) sets FMODE_SEALED.  ofd_seals_fcntl() reads
file->f_seals locklessly for F_OFD_GET_SEALS, while file_sealed()
short-circuits to false when FMODE_SEALED is clear:

CPU0                                    CPU1
file_add_seals()
  guard(spinlock)(&file->f_lock)
  WRITE_ONCE(file->f_seals, ... | seals)
                                        ofd_seals_fcntl(F_OFD_GET_SEALS)
                                          READ_ONCE(file->f_seals)
                                            -> reports seals active
                                        <sealed syscall>
                                          file_sealed()
                                            READ_ONCE(file->f_mode)
                                              -> FMODE_SEALED clear
                                              <-- bypasses seal
  file_set_sealed(file)

A task sharing an initially unsealed open file can therefore see the
new seals from F_OFD_GET_SEALS and still bypass enforcement in a
subsequent syscall such as fchmod() or ioctl().

Setting FMODE_SEALED via file_set_sealed(file) before publishing
file->f_seals (paired with acquire/release ordering in F_OFD_GET_SEALS)
would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D11
