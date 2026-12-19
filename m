Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693434;
	b=TGdOn7NBLcimDNScKRtTPwOa9c7NIY1JTax+gKODNnPmaX7bSQksAIJiOtuDlVx63U1J
	 2CtO62o5cuKATHVFiBfnrZJJem5qCB+AQ1v2aQl533D1vlD9CevJF9qGPUu23BZmwHDTR
	 OjnIqiLBJaY2U623GuCYIQRTkCbeHwnkj0RlienT0/PG+zhh6Lsc2Nfuh9FAJlvu9uoUp
	 OU8NHEQtbEAvGWGJ9VwPBV+mvXdZOttCc8Pb/NKUjijURwN+NBsHOyewEfpU7yqX0XomF
	 ilC8L/Riz2QjXVktBBHLGRevgRSunRGmmCXjgi78oBlZkHFDcXiv7/xRokL7fICQ9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8zM8WslsTJawvrJ/CPkBswwAtm0XsJ3PSXrKbx/kk7c=;
	b=1w8V+2UMCDj9SDW+Wt65p9u3mAJQfHfvwCRecpC1nisitbiKeWyZnjCHV8H2bbBmOyDt
	 IptcN+DWZQlQXf+nAoM8fN/3Kjt5R6LAx9DGGX8hz9qWXgQu4Cau7l0MItodIRwbgP62T
	 7AKUyO0jgSZnPfqKu8OfcAnkJHsTcwksTMWp7F5RfSLZ0LIGD2bGjoRR/RE8dOCgwhDVk
	 h3JCofd5xZkrITkKpPm8EAIWrf6cUnyize2F5j/nlYqN3M4ixSNRyGO3D0KVmmVHwNRlV
	 Nh9W/A0j8VJkMveJ34cMtpa6SUTyEDFXcxkcPV/2A1N8QtEMFyamaoKeqvb8ETIyFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNsPzS1y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84746606A32F;
	Sat, 19 Dec 2026 15:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNsPzS1y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239C11F000DB;
	Sat, 19 Dec 2026 15:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693434;
	bh=8zM8WslsTJawvrJ/CPkBswwAtm0XsJ3PSXrKbx/kk7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YNsPzS1yu89B1TTKEn6FPsY6lNSpvfdROwqnWQy8kRsAzuSjdnncWVHlY+fl9Lk9f
	 Ky0GRDf9zKoH+UnqHAoEIgcUqg0Yn0lVE5RWqq1DGA63Q+uhHsOTX/qNXrgHWBARL8
	 eAunRQvG6DIGMn9zqP18clAn3Gd9U+VLS0CvSE+S/YSp+PeLveqHVndfPP1YH0Vo53
	 97ycbIt+Bqt4NN4JocZmV8FUuua9czB4Cp/YNcsBs585T+mIU5X4BfMRw4AR36PfOa
	 FbBay24DaSchm8ODd8qEwK4e5JIOd+lLOfN+SGWMvLe1sX9vEJ0Ack4OeceCY6p6HO
	 spW4PS14185hw==
Message-ID: <sashiko-outbox-279582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 07/15] fs: add F_OFD_SEAL_IOCTL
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
 Kroah-Hartman" <gregkh@linuxfoundation.org>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, "Jiri
 Slaby" <jirislaby@kernel.org>
In-Reply-To: <20261218-b4-ofd-seals-v3-7-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-7-93593b025d9b@bacik.io>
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
Date: Sat, 19 Dec 2026 15:17:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tty: unpaired READ_ONCE(filp->f_op) in file_is_tty()
--

commit 3963c5eef2a7a3ce50f29af30c4b31e7f0e9a4ea
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_IOCTL

This commit adds the F_OFD_SEAL_IOCTL seal to restrict ioctl() and
non-socket IORING_OP_URING_CMD calls on sealed open files to a small
allowlist, and introduces file_is_tty() to identify tty files.

> diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
> index 150052f6d9dbf..b111c880b86b3 100644
> --- a/drivers/tty/tty_io.c
> +++ b/drivers/tty/tty_io.c
> @@ -739,6 +739,19 @@ int tty_hung_up_p(struct file *filp)
>  }
>  EXPORT_SYMBOL(tty_hung_up_p);
> =20
> +/**
> + * file_is_tty - is an open file a tty?
> + * @filp: the open file
> + *
> + * Return: true if @filp is a tty, even if it was hung up
> + */
> +bool file_is_tty(const struct file *filp)
> +{
> +	const struct file_operations *f_op =3D READ_ONCE(filp->f_op);
> +
> +	return f_op->unlocked_ioctl =3D=3D tty_ioctl || f_op =3D=3D &hung_up_tt=
y_fops;
> +}

[Severity: Low]
Is READ_ONCE(filp->f_op) here paired with WRITE_ONCE() on the writer side?

ioctl_sealed() calls file_is_tty() without holding tty->files_lock, while
__tty_hangup() (and snd_card_disconnect() in sound/core/init.c) updates
filp->f_op with a plain store.  An ioctl() such as TCGETS on a sealed tty
fd racing with a hangup triggers a KCSAN data race under CONFIG_KCSAN_STRIC=
T.

Using WRITE_ONCE() when swapping filp->f_op in __tty_hangup() and
snd_card_disconnect() would pair with the READ_ONCE() here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D7
