Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453083;
	b=CdDE5wylmkAy28ouPXnKlf7UyWcYLF7P98CzFrw243a7cA7EqBYT0r36H/1zd88PD6Wk
	 NGSHu328zpdyLAfKuIEZI1mN+ctabZcYfC9x9bxUQOk+94ZtsO2rTx4QNTi7Z5Gto70nU
	 RaEzt6VzZ9/WhaWfeOll1tGjJe7TXaaBkdUo9d4Hg05ZwqjUih1aAVqTwNBAgS8l3gAaW
	 bCvpmJhvX5E2cCEdG/NYUvCVpc7rmke546N0GkLwQKmWYA0Uc7MorKjUE1l4K8NX2SrY3
	 0MGAyKK08QbBcM39Zr2AJzIYiTnZ5eOEQ9qtPlgcPG47P7J2PaZ5RESAQqgIgCBmbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453083;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NG/OdPed+Ebj3V6LTSV/e+ATGa6cEPcPPiyHgNdvVHc=;
	b=rdVhrbV+l+Hqt3/zHubKDcVsU/Xt34u8EyQ5IYwcE+o0MLybMc4kJWhCPpdLXgjgY2WF
	 wML2kVU9fsWbnAj6jWoIqOV5zgWXAEZih99Tm4SdfS7eNXaOhngZuGhJHWc+SE/4rlA//
	 idVfnl/Tmt6AwmxXvhWxUd90BkGOmJk+j0iCDNqmr+CLvXnIa2a/iEbCn6w0UG4Fkh7Y/
	 TpBBNnPKTQXv5KRknmU2YMgFvhJtHoutezT7Aoc3uiy0lyg0nlliOb4DkZPhtEiekzzO8
	 h8mqoeDz9NWDPsqNebBQ5Iu6vFbv/fAQSYEZoiLNASNcbs3F5n3dErlIeCWBzEZOHjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DG9Q+hMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E994606A320
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 20:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DG9Q+hMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFF01F0156B
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 20:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453083;
	bh=NG/OdPed+Ebj3V6LTSV/e+ATGa6cEPcPPiyHgNdvVHc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DG9Q+hMayDkFYRJHRG2cUPoBA1XcudbdfoV5k1YvrvpBUUSigF3RgE+AW/Vl+uSl7
	 pvjgjGzYQRJvrHHKtBDSByYZUf/MeyOkZqezrx6Y07ItPXBlGbe7BQw4QX/J3qY80c
	 GruHvul7bh9/NjgiAAjr8IdFgyOUSEQ0yBGGhxerfKD/MbJ+4+KTmdWeYpeXvZPRl0
	 pCMOIpxecJh6Hiq4vw2iG2mMMCL62SsFXGgq87JTM9sTxRCG37AtP70eNEQOzp7sw6
	 lpDmAsGEs95ynmX3NEf8li2dC3npD22HVg+tqJMJ7o6jljFHmyPrvr3SGKeFWZdbp1
	 3D8MUgGqdCaDA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c54aa00e9bso1404556e87.0
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:31:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRcwpoFEeERrZetJi1FPZihzuf4E+1NLvC7n+RR1ZKJ5osnmEAC/mCP94hIlJNygA/BpYBAK5INQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrD7tdkS4SB2oR0r9h6zWjCOY3OoDh8Z4P5nYkTqT0RVjoUjXm
	EmNJo7RqcR5bSFU6Zr3jvJwMYfw3KpTQIYiDW4uWmScKAcDX+65tim46tVBZrcJ42HsLe44cOqv
	QCO7/B2UajfEsNy0I1XfgZ5GtW+Tj/LUKXYVvYNdz
X-Received: by 2002:a05:6512:a8e:b0:5c3:a7d4:392 with SMTP id
 2adb3069b0e04-5c54bff6da3mr1177699e87.51.1797453080886; Wed, 16 Dec 2026
 12:31:20 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Wed, 16 Dec 2026 12:31:08 -0800
X-Gmail-Original-Message-ID: <CALCETrXGmDqY9zv-e8z8=VDe=Aq9-MoHovyYXoEmc8zHhitZUA@mail.gmail.com>
X-Gm-Features: Aa3M54r9gfFGmUKrAPdBxfxisZGvneWi8PGWb6pMUR26PnO3XeX8-fzJJb8TRuo
Message-ID: <CALCETrXGmDqY9zv-e8z8=VDe=Aq9-MoHovyYXoEmc8zHhitZUA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, 
	Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote=
:
>
> v1: https://lore.kernel.org/all/20261214-b4-ofd-seals-v1-0-568b92b95aa7@b=
acik.io/
>
> v1->v2:
> - Added F_OFD_ADD_SEALS and F_OFD_GET_SEALS instead of using F_ADD_SEALS,=
 as
>   Jeff suggested.
> - Kept F_OFD_SEAL_ALL, but in a patch of its own, and F_OFD_GET_SEALS doe=
sn't
>   return it anymore.  Jeff and G=C3=BCnther would rather not have it, but=
 a container
>   manager that passes files to something it doesn't trust should get new =
seals
>   without having to be updated.

And if someone adds F_OFD_SEAL_READ?  I don't see how this can work
well in practice without causing obnoxious breakage.

> - Only the process that opened a file can seal it now, instead of everybo=
dy
>   with the same uid.  Otherwise a child could use it against its parent
>   (G=C3=BCnther).

I continue to think that this is problematic.  And I still kind of
think the best solution is to make sealing be an open/reopen-time
operation instead of something that one does to an existing OFD.

A middle ground might be to only allow sealing an OFD if the refcount is 1.

--Andy
