Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451696;
	b=2lc7KZZw2+uTaK5XR1zFh/DRPV/XlmD0GtcJugvdt/Rc+a3GoSryq6u1dK8sOhduGjHs
	 1mr0eO6RZafuOY+V+EJG54qHaJNpqEKTpGUH816rShaMxWPcVgyITlfj6yPEkGYIbmhYn
	 wXtw6jt+AZApHNXkhQFpUwZxU1puhwyK8cdMVEgEeNTB4fRvZ4B5o1D60NL8MESbLqZoU
	 EON9Yny4krAyZu+16s1+vhaXSvLRRhhK1jH4/jxjrFBjytPnv4Y4AgwddAlZyeZbi0g6N
	 ZxjKyGZJYyXGakP7YZhI51WyRfowsZkvyecM+Ugrw9mxWKtgikILbPP/DKImivcF1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TDgTLIduvdkvpmaz804cFbnB1KcHsCUa74UtsGQOEyg=;
	b=q9p9MhwCgFsq2FfZnWd/0wjh4kRd66zuhAejMh8TjatkaKVbgbLABWAYxeLi0oZSs5/0
	 6WXiLPvhfzoBh4TXBpdOODp5yU/BQ2Z0spx+wPrTVcV70RRzKtTDYubJBR43WtxOcbU2y
	 YUShpepST/cD2GKoSggWyfuezvFLhNq9h4cB5KXOC++a3zp88jd/5OnaUNL5yTQdhkRcf
	 joWnmzrPaNPJnGKe4dPi7danwLA43nLj1a5XGWwI+dlCODZkBWlUOYAkkmW/pAnQ0jmsA
	 jYjY19aFOxV1wLpbKTIN/bqLATfzWvEYQ8k6G7KIgBUUSaDTV2GmdSTxW0QmHcLgh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di+JJUTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36430606A31F
	for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 09:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di+JJUTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2011F000D9;
	Mon, 28 Dec 2026 09:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798451695;
	bh=TDgTLIduvdkvpmaz804cFbnB1KcHsCUa74UtsGQOEyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=di+JJUTK6vgSP7ibbmejs7F+pPZxoNxuxq64+a8YoKu9nAQLXM7Vps3J+Vhjp/KTR
	 RtALnujjxE91bdLdOAUXPV5X4iNSNZRh7aU3D0FtiEimhZrjcEKLlS4wLiYijHY6Nz
	 +BJ774hTBEu6Kam8sV7rup8N+NnsbRAEKkBpmXRuciB507Ik70MgAJ0dUBm7m2H2p0
	 fA/HtnZ8mD8xaiDhBfAyBDjT+sTTYGmlkIqZot+VG07Ti1H6AVCxaopl73pZ5kxQba
	 j1nTxSq5qqGxN7V7wQZRcwDcJEBs4D3uVYatcnZZGkq3EXa9jtjeblwHgVf2hKSYEc
	 FS50EjZKRBtMA==
Message-ID: <sashiko-outbox-290194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] keys: Enforce keep guard when moving keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingyu Liu" <Edwardliu0214@outlook.com>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, "Eric Biggers" <ebiggers@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Randy Dunlap" <rdunlap@infradead.org>
In-Reply-To: <ME0P300MB061857E1B9BEB770FD493DA7AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
 <ME0P300MB061857E1B9BEB770FD493DA7AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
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
Date: Mon, 28 Dec 2026 09:54:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] keys: KEY_FLAG_KEEP check placed in exported key_move() instead
  of keyctl
- [Low] keys: TOCTOU race checking KEY_FLAG_KEEP before locking in
  key_move()
--

commit 82ace867345310197a832d8ef2ceaff54c9c5622
Author: Mingyu Liu <Edwardliu0214@outlook.com>

keys: Enforce keep guard when moving keys

This commit rejects moving a KEY_FLAG_KEEP-protected key out of a
KEY_FLAG_KEEP-protected keyring with -EPERM in key_move(), and updates
the key_move(), keyctl_keyring_move(), and KEYCTL_MOVE documentation.

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 5080047ae4d71..af423a8c416bb 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
[ ... ]
> @@ -1549,6 +1550,10 @@ int key_move(struct key *key,
>  	key_check(from_keyring);
>  	key_check(to_keyring);
> =20
> +	if (test_bit(KEY_FLAG_KEEP, &from_keyring->flags) &&
> +	    test_bit(KEY_FLAG_KEEP, &key->flags))
> +		return -EPERM;

[Severity: Low]
Should this KEY_FLAG_KEEP check be enforced for userspace callers rather
than inside the exported key_move()?

All other KEY_FLAG_KEEP checks live in security/keys/keyctl.c (such as
keyctl_keyring_unlink() and keyctl_keyring_clear()), leaving exported
helpers unrestricted for kernel callers that manage KEY_ALLOC_SET_KEEP
keyrings (such as turris_signing_key_release()).

Checking KEY_FLAG_KEEP directly in key_move() breaks that contract for
in-kernel callers.

>  	ret =3D __key_move_lock(from_keyring, to_keyring, &key->index_key);
>  	if (ret < 0)
>  		goto out;

[Severity: Low]
Can a concurrent key_move() race with __key_instantiate_and_link() and
bypass this KEY_FLAG_KEEP check?

__key_instantiate_and_link() holds from_keyring->sem for write, marks the
key instantiated, and clears KEY_FLAG_USER_CONSTRUCT before setting
KEY_FLAG_KEEP on the key and linking it into from_keyring:

CPU0                                CPU1
----                                ----
                                    __key_instantiate_and_link()
                                      /* holds from_keyring->sem */
                                      mark_key_instantiated(key, 0)
                                      clear KEY_FLAG_USER_CONSTRUCT
keyctl_keyring_move()
  lookup_user_key()
    wait_for_key_construction()
  key_move()
    test_bit(KEY_FLAG_KEEP, ...)    <-- false; bypasses -EPERM
    __key_move_lock()               /* blocks on from_keyring->sem */
                                      set_bit(KEY_FLAG_KEEP, ...)
                                      __key_link(from_keyring, key)
                                      up_write(&from_keyring->sem)
    /* acquires from_keyring->sem */
    __key_unlink(from_keyring, key) <-- removes protected key

Because the check runs before __key_move_lock(), CPU0 can pass
wait_for_key_construction(), observe KEY_FLAG_KEEP unset, and then unlink
the newly protected key once CPU1 releases from_keyring->sem.

Performing the KEY_FLAG_KEEP check after __key_move_lock() acquires
from_keyring->sem closes this race window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ME0P300MB0618DBEDFE=
7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM?part=3D1
