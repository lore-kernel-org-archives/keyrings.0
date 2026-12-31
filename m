Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798739961;
	b=W6/8eQK5Tx6fi9XLZs2edhkkXEBgTvNR2PIGWmIjhltbmfPZI7a+5i47EMc0EHBXQKDc
	 ec5Fg9qkinqGR3enciE/q9+PRZwt7Y+JUHRFx5zP9qJXQpPEregREfoMMNRsta4TDoJsL
	 e182/hC7BOuyiWB/ojI5VXCmUTB2Z7scxrFpGh6AQXl0JkibozlDawD9oOHDft5xnzczM
	 ZaSC1nB8ZEd/n5xyQweCrI6Uasb1wrlPe5mtOTwUSM17tilhjFP1/yayEEo4pR5GdqX2R
	 ofneZtfKN3nmWcgQ8idNb7wr8MD1e5y15hFfUrP2Q06o5X75tQp1z4+reQFmUKK2sog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
	b=dJL1nycZ8RSj333ll4COHhrZZXlrA0tnaVKUyguEgJQRZzVu+uUf0v7puXU00JbkiRcL
	 OqajCbjsuJxuRiiW6lW75to+wubS/BymLo8snzuKi/48Q3UbDkixith/OBF7rMBSfJ7so
	 HQZiPfad66bwtWUww0ky2ZYHREGBWXnXxzrxNemYjI5WEPMNUbdnGRqpQnRhi9rLKi00z
	 GHHu3DQrgNkLwQvoaF2I+R5i8uEkZawHdp1b6sBHztIHP+kZE3GM2sO16IenLvwZhTz4A
	 +uadoVR9Yf0DcxhvNJZARek20fI9Sta+Rg6dha6YNyfHtpzY9nTSKbR2U7VgmkMxSWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TyDl9ND;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B93606A31F
	for <keyrings@vger.kernel.org>; Thu, 31 Dec 2026 17:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TyDl9ND
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681d486a0c6so2830132d50.0
        for <keyrings@vger.kernel.org>; Thu, 31 Dec 2026 09:59:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739960; cv=none;
        d=google.com; s=arc-20260327;
        b=BFkVF6M9vvR7cj8NmuHnxzrN0nqCPhJRLf18+HI5bSaUl8EH/5skyoifhDtn8mDGeC
         JwQ+N/vO4Q0a76BUILzfk0tyiX3sfto+PvOTrF3fsqXEUFVvozDpAAFRar/q+yge/+UT
         TZPbu+c8WITYvqUlf4ivBrPwehC4a1iDwAwS+v5YiRxnGcjlr9qlP/5gvEw7PosDjqgH
         vYb5cC9uAsl069YKy3ISVjr2tLfHYrSQuNv14FOceP8DiieaeQ7z7//g7iP4MuYMfwA7
         2orqGRJL0i0DN1YobLYpZr+zLOn1uSGaQR36pfF5UURPwXvFyOVdr/b4HyQDh+lehMQo
         j9Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
        fh=2mpWFWyVo6aAo3zuB+kihDnyTeURpRYeOvB/JSPHhXA=;
        b=T+6CMh4FR4L6TUhEaa4cKffrNMWnr/bsf4h+ZEIaVY+Xq/lurK8t1pR9v+NlliPAr8
         zvbw0lIQZUmVaEjOdMfYzDAQU4WgoyZYlgLrv2Duf+5ZIURKVjfBZzdr2kQl8CwdQlRA
         4j03dPzgKeyDfxuDuIExgrS5ZCpeESKOsCw8bERCPa6lAQkeYc5JB9dxoEtwNLv03z1z
         7Z/PEqVXQEKgLqnfRP/NnUWzfVvt8YGHU408Dpy/tNyFFlJcznc+i3oGUhBQLBMdhU8E
         dpEWJS27kBVthBsAOIGG7YPXEjJtMJ8lWZZqCC9R+FOwWPDR2KMPNDcDWHKUzzMq1W/2
         WI7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739960; x=1799344760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
        b=0TyDl9NDM9c/lMvWjTQeWF4pd5olQf9VkMeDp350oZU3wZfdgpkYFSmnuOJ5BL8wZq
         07MhymzPf7nSTY0oKl/hh49sHtuvOWY/2RJI5FeUGpElwmjf0X4c5/O+7tVUM38i1X6R
         YepesB6xZMFs0gln7+xcAa4XFAJRyXEiewmBe2wBfY5v0U2PAuhXMFVmyI+QHYYYnWO5
         QjcQxb7fjYyd6SuJ8BzQbU6XNCDe8w8wH5hVilCeRZVUukgPRez/D6IJnOJ7K6b7GsbM
         q4LjkPgBNgOkI2kE7XqAEUmpk621p0owNTDk3f0xzPE3KmKBa2w7fzyRLtoqrAp6iDb6
         Ys2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739960; x=1799344760;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
        b=PSa+SpYugM+uRXrInxNnAXEnpKhIROlXkGK1BYY7fRfVqmpt9z8kCP0A11it4EaT5A
         xIbUoA4Tc96ErLqMKd8nQX0ZdgJ3mYguD7CzHawSnTQh7MtWMUz2ysCFcXvU3JaSMFKc
         lAUB0U0BbTOoRJQ/QiEOaI2n8Xc9FI/H1vRgCcvZAf0Bg2yi+nXtJCYQu0kBBpSEgAOe
         Ulp+72+aO4XuFt2wxe/0S+vL2iWeNw8tAJaPggO355fZUmAKqr1EHGpb3949XTYtSO6p
         TB6Nqr/Ouk4lHMrC2FHYkqeBa4+W45AHmQ0KCpE5Fz44rs/W/TkQ51Yjw7oyaA8hkmNG
         Qucw==
X-Forwarded-Encrypted: i=1; AL+hErFD/zo1kdTTzxzVCb8FDWVV7x8HRuNZlK/sGYe51/12QW18DYbjHwxXLfFjCAupJQqOFtlPCa1FXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdSGoW2UGPb8c3mgkOvFLosfemlhnBE5wypWysaehR/UOLpgHr
	xtOcSMYP7b4rQt5LXEuUeDT38kUfAxodVrXQBmEFRWiywuUGqirTUR8Z5zZPI3ngz9vbA9oEIJd
	jnPg4q8HosD9tO0M+VIlkmqOYTnx/bcw=
X-Gm-Gg: AZFdTZdYO1tXCvUFlMktskbMlZERx1pLtueOOUlc1WvlPsT5i1qxxOlhAw5+4cynfex
	X/B7Yec0g9ykjIy+TJHY7gOYjtkI746bbK8EfJjCcG8HZAJ/rygfii02ze64rxvnaW+D97sIEn3
	9d5gak1uxLI9jZXAUpkDLEN7jMvIb9TPHt+yEZAW2YiT8/RNaOaIUhWIEqMIOA/pRgGAQ6yucJE
	cX5EV48IhY2EWtDqtw+kIk8BhJbgEWeiEvwm3H0SiM6HI55PzT0aZZds4IB+fe+jLtIXtZ37JZY
	7xNl1NO+lR5vu5JV8tIdiGh2Mg/fwpVvcvF2cbmXlqB1s+QKXQNHy6dY+z2PxGYbZkaD+ZcJp24
	DXoiZolAbJzRXBLDvUqCa8bH8JUckSWJVNyBus8Vl9yzcp/FYmqJLEeI=
X-Received: by 2002:a05:690e:12c2:b0:681:d799:90fa with SMTP id
 956f58d0204a3-6820eb7ec82mr7314504d50.83.1798739960381; Thu, 31 Dec 2026
 09:59:20 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230202921.2932-1-ryingp@gmail.com> <20261231093607.945029-1-maguicai@kylinos.cn>
In-Reply-To: <20261231093607.945029-1-maguicai@kylinos.cn>
From: "R. A. Yin" <ryingp@gmail.com>
Date: Thu, 31 Dec 2026 09:59:07 -0800
X-Gm-Features: Aa3M54qe5vrtfVMVL6W5pnWSrdkK4d5MFeUIPuBB8WqUjR0nfCZQw04MJ2qOfQg
Message-ID: <CAJZZNz2SA51M3Jua=mYdKPoGVc0KnEyqABfBWsLwbwmcwu7w=g@mail.gmail.com>
Subject: Re: [PATCH] pkcs7: Fix out-of-bounds read of indefinite length certificates
To: Guicai Ma <maguicai@kylinos.cn>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:36=E2=80=AFAM Guicai Ma <maguicai@kylinos.cn> wro=
te:
>
> On Wed, Dec 30, 2026 at 12:29:21 -0800, R. A. Yin wrote:
> > Drop the adjustment.  Well-formed indefinite length certificates are
> > still accepted, as the length already covers them.
>
> In lib/asn1_decoder.c, the constructed-type end ops subtract the 2-byte
> EOC from len.  pkcs7.asn1 matches Certificate as ANY, and the ANY path
> takes len from asn1_find_indefinite_length(), which leaves the EOC in
> len.  No other callback under crypto/asymmetric_keys/ adds 2 bytes for
> the EOC.
>
> Tested on arm64 KVM (KASAN, UBSAN, PROVE_LOCKING, PKCS7_TEST_KEY), base
> v7.4-22502-g19ccdec18fd37, using add_key("pkcs7_test", ...).  The
> malformed message ends with an indefinite-length certificate missing
> its signature; the unpatched kernel hits the 1-byte slab-out-of-bounds
> read in asn1_ber_decoder() via x509_cert_parse().  With the patch,
> add_key() returns -EBADMSG, and no KASAN, UBSAN or lockdep warnings
> appear.  Signed messages with a self-signed certificate, in definite
> and indefinite length forms, still pass pkcs7_verify() and stop at
> -ENOKEY in the trust lookup.
>
> Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
> Tested-by: Guicai Ma <maguicai@kylinos.cn>

Hi Guicai,

Thank you for the review, and for testing it on arm64.

R. A. Yin
