Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693428;
	b=O9aXA/oCle+eT3JQXlhkqe2xNDeo93rqu4VOdFY2DxNhihNfWL4cyQmERK+En4blMwB5
	 ap0pSRO6OOE2+BApRCRelwHdvUFw58RoodI55/GcRtyzHlbkJv0tb/UIXoPomfCibb+tQ
	 5pORAdfbUJCUdwQAkjLg+WXwelUd0/M0Kslg9fNAVdUTYSJdfEZ18Ris/eXnL+mnIWu/p
	 GtLTleiPvHzsAEZ0/OSGjTqmtpqscaw8Mjf8eknNkRV/XIU9r/YU2SfTk9ffXC9v5VmVk
	 jKW+Nq0ZjVebrMiA2KnkIglfrkcCspOxTgBSBgMAlUclH+JhXMMGK2/jm8wZI4Iw+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qpvmJDlSPbIaSvpkdQxGGbxk+7jvy4XcVUwK8q3VmJ4=;
	b=a2WdgAdVxxyGWja/yS3mqjTG82pwmLDk9BUDwDdzAlGvGRQ54t3gLW1288dMlZYRUru6
	 mJZZgdMckxpJNCGo9/Oyg8DJ2c5IerzO3aIiTWderPVe/b2c6AyO0XHiQcv/m0jB626ex
	 uL1nX1R8tHjpK+bp9x35idz9HPvxH0IlkJcT72bnMMGidTdnuYhSZTmk/UeACnMG5uOln
	 miUbA3VUq/zlzUjP8nls+QBeZ7JjQp0CbbfFJXHW2KO3RClwiZlVL8GKfAleUnvz501Eh
	 NItMzpqQu3B7IbiPhkibvxVkXrZkvbi+tamUt/+sDShVJXgdNSBy1o2jjzC+qqeJv/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y42kS5Bt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998C8606A32F;
	Sat, 19 Dec 2026 15:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y42kS5Bt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D016A1F000D9;
	Sat, 19 Dec 2026 15:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693428;
	bh=qpvmJDlSPbIaSvpkdQxGGbxk+7jvy4XcVUwK8q3VmJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y42kS5BtjsM9pkfU05xbhPaa4JuAysviGz6/jvQbBPSI9wF5LdSncA2/dgA2C/x6i
	 ZAyYynOyBgvH9jigNwlu0Nuvto0oyAh2GX/f6xeFGPC6gqr8olw+h66Mn656T0FTU5
	 mgMfnJdUKOeE218+2WvbzmEkYBihtm2zMjmeQIYFVLNhkFkQnxczrZP6s4o+nnFoHm
	 jicLb5WYzAfkkK8nqPaSySt3lpPHMP2pB1oh7SQ9uvCfv9/s/CxyHYmWu5/YaTVfKL
	 MR4nxSBv7lKlJJUqSkuejoP6qHuiVFrB/k6+5SuDlO+M6UBz9r0Yf+p1rdW50B4uyC
	 2VTVXksR1RXsQ==
Message-ID: <sashiko-outbox-279578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 03/15] fs: let openat2() open a sealed file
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
In-Reply-To: <20261218-b4-ofd-seals-v3-3-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-3-93593b025d9b@bacik.io>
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
Date: Sat, 19 Dec 2026 15:17:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/openat2: stale tools/include/uapi/linux/openat2.h
  breaks build
--

commit 5cdf96e7997d532f2b3b0376bb48bc6e494fd1d7
Author: Josef Bacik <josef@bacik.io>

fs: let openat2() open a sealed file

This commit adds a seals field to struct open_how so openat2() can apply
OFD seals when opening a file, and updates the openat2 selftest helper
for the new struct size.

> diff --git a/tools/testing/selftests/filesystems/openat2/helpers.h b/tool=
s/testing/selftests/filesystems/openat2/helpers.h
> index 3f01fb68c5a6d..d04ddf1adf7df 100644
> --- a/tools/testing/selftests/filesystems/openat2/helpers.h
> +++ b/tools/testing/selftests/filesystems/openat2/helpers.h
> @@ -21,7 +21,8 @@
>  #define BUILD_BUG_ON(e) ((void)(sizeof(struct { int:(-!!(e)); })))
> =20
>  #define OPEN_HOW_SIZE_VER0	24 /* sizeof first published struct */
> -#define OPEN_HOW_SIZE_LATEST	OPEN_HOW_SIZE_VER0
> +#define OPEN_HOW_SIZE_VER1	32 /* added seals */
> +#define OPEN_HOW_SIZE_LATEST	OPEN_HOW_SIZE_VER1
> =20
>  __maybe_unused
>  static bool needs_openat2(const struct open_how *how)
> @@ -122,7 +123,7 @@ static void __detect_openat2_supported(void)
>  	struct open_how how =3D {};
>  	int fd;
> =20
> -	BUILD_BUG_ON(sizeof(struct open_how) !=3D OPEN_HOW_SIZE_VER0);
> +	BUILD_BUG_ON(sizeof(struct open_how) !=3D OPEN_HOW_SIZE_LATEST);
> =20
>  	/* Check openat2(2) support. */
>  	fd =3D sys_openat2(AT_FDCWD, ".", &how);

[Severity: Medium]
Does this break building the openat2 selftests when usr/include headers
have not been installed?

tools/include/uapi/linux/openat2.h still defines a 24-byte struct
open_how without the seals field.  The openat2 selftest Makefile falls
back to TOOLS_INCLUDES, so building without installed headers picks up
that stale copy and fails this BUILD_BUG_ON.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D3
