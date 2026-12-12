Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797069088;
	b=FWvBRAZer8cTiEFoqdXzf5DIREUia8Zqym+EWOBmW7qh6FuYuuSY5fnawtWDU5nTDLDo
	 k+fuZWQHeRc6enRK8nXbKiqzR/oejMPk1p0mNLeD5pieVpl1400/xy+aH6VjIfyG1CbjK
	 fFJObZ63h9DqCigD7WZmnmc8SFwHnbd93pmQNUW9x3Lf9Uit/8qVco+BM65AS+pRqZw4U
	 NUvo/U374D5olvOnb3kDO1O7kqWYKwSrcIY4mS2HG5vuf/F7hg2zMn/TYl0hTHdgSmeMY
	 za7JG9HTXU9vcngAnFx/usAnwZueoDctIMi0wG/g8VJt/PTeXSGB0serDWkqLcWDf/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
	b=kSkP54IU9/5cp8+0iJ0LjWc404pqVhL5dkiXZgFO/wR8LBA9RIvDXU6abNb80f9+33p9
	 C8QiTvOTB/t5YSVqKFVmOxzpbF2SXE4QdQyp7q6xF4N/860ZPejN4M6f4H9L9m6Z5jPHG
	 9BQMbMSa/uZLOQhC4IxLGOCldN7o/B6cD4vJIEn2oj4tsN9NQgouegHfvbDkMXrT/Y6G+
	 rRsaRyxmPByXGhYoEPjY8IeCiyzgkVVVaaFlwE/J0invRUaOp6bIzlHHsRmB8a1c9XljB
	 yh23+J1jpaJj7ypxm3HPRelo686sAjdo458btsmAYiL3fEYnbUtVWE5/Rk53/P/V7+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15A7606A32F
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 09:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67c246c0c60so1308405d50.0
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 01:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797069087; cv=none;
        d=google.com; s=arc-20260327;
        b=oqnPz/2/xDzdqrMlpQ4YNH4o5ObdmF5DjpSn5fzE2wRwQ4JjMghftIv2UQnC6n7ExH
         Ntk1VbS3jJxnaUqrenptOLMxe0qlxFeHTsVFKykRlnrdz1teKKip/+5DfIivaUUcN+6j
         n7LsEZRtpWRwJh2c5J2a0DNVz/bGWTkIKo6fG1FQkwauhMEPpTGbf0pE/00kLwrh+TtT
         DitDoOeQE2jNvuDAe1dVRovYoykBSTZ0JT+eFWeWAdfvMKezxW904IOHAL56XnZm2oqH
         kdwrfVuMDn9MPXqOqBQe1oYV0GVCeNUVJKSYYgCyb1vIsBWpUVKSUu/r+ARLFHk5kMqW
         7iqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        fh=2W0yNGu+LbDvEsOkFtfI6G5XzE8hUxQ2WtGIoFEW9Go=;
        b=oob7iKhxLZetYzKe0BybHTHNTdN+EDCHrVxUKP+XHyjJ7cdDg0NYKE/J0ps7pUKGOx
         fcn0vIjPdDNMzlXjYFs1JT0E1EER4SgMJOfNfL4P1fq7QZH5jRJedHIHcl+BlCo2C7KU
         NvF96hXZWSbfEPG0R4YfDEGYTfkEn9W+Wav29jFhA638irRjerBI5vryjMthoeXhq/Nd
         RXcZc1idOhE098/+aJUbzxlKtT8JEnLW3stC7tobGMGkFQw9zPnyycA9mUsm+4L8SI4P
         BhEVlvB5aG4DHW2lwPTIdBDpLL8ZFQnwspy+FKMWHD7H05RRijzK3TNUeUXyhaAzchLu
         1Fjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797069087; x=1797673887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=p3RTVPXvyXn/4j7alxh4PsNUAFOQTXhPlw3LWpUrN0ZrlGK5wyqWMNJcF3hYwFITQC
         5z81V3vrSnQrx/209k0L57LldaHjfVyke5dIRjgAQnaxW7dTyXyA8dk1Y2J2DrytBB77
         BSDv4X4wyDus9rzvE1ED+4PNsba+BmODWpGvqm+orohcWfQEYHXO/nDiBIxsk4+novwg
         SL0IMmE4r/QskwDaeyOonkfFef5SbvJuU+7Otd2zHoH6kn+OhZxz2Kv/iyux10EjRih4
         W7rhCD7QBGvK+hApYAMkHTwARWfDhnz1U/dgo40yuw/uF4PHKyCAlvtcXoSrIWkK6AXi
         EGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069087; x=1797673887;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=xE4javjuhx9PpMqNRf17hJsUyZa/41SCriosHtbDmf5dNsX9venpVIaSkfm5Zi2NxS
         T+sdaFYbTU1N6Xcpx7diSdHeBw0jgMi4BKPiT8/tEEatGUM+h+ccIBeA9HsRmamki5hx
         3Cf7w9nZD21Vd86B+v2l1ZvVfZo1c0x1zDrwEBTKltU2gg+EN8p3x8r5qsNz6Q42V/4Q
         3GYRutrhgzC5iaKFDCth7jQ95nsAC0Fy2gV71kxCzg83u+NEVxZ6Nqlh5VSDm7OO+m8I
         OnVBoGxgoBjm5Kx87mjGQMrF7uVkDh+27SlMwIcaclLYhAuVYsCucQItyV9D+nPtFvEZ
         WlQQ==
X-Forwarded-Encrypted: i=1; AL+hErFRMeek1z8ozmNmsJ1JxIsRatiJD47foBU630FW+ksBhYik8Sr6gIPIfrL08Hw28hFvjw2Yfvm8dw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHj1QRVl6GLl72ZXecFnPyd1ES+yCKSpPSLGa9UsRGQ2g6ddxZu
	lLgtDOu/niWNBb2D78yclGVABf2OymOl4QbYGbR//6g4h8ipKYbrj5MNuvJucQZ3XW48qajf84H
	y3pC4JNHmrcDT7WCdgnqmE11F5DDzGeaHmN2Uk0qUQNM=
X-Gm-Gg: AZFdTZexSDijEet06+YLZtEKzIM/A9jkoa3fT8MuxY8/RAGMzAjrv/2iVqksQ/mFt9U
	nnXI8SraGDX6jHdmNx2vphEkI2BidArsHB5LobAcrMGMG3RTg3iYvTVhbNMafHSc/cODFASAIM5
	houUGrlf/njW6A+gMhN0hTbRoUjg3W2VGHMAXGTl5dH+8RT9SOtm4hlM9NH0j0sY362p5dxQmHM
	FY7qpuOmKxCvM1OHeeMiSYRjr2mKCM4AtEg3g36p7aS2qDqbKqov+E4yYs3ZvzuSMdls7tLHYZq
	KdnxUxH+cF4aE0GNvzmJ9IbSzmTgKUyLt3b9zpIrpVm95gZ/9QXYbzFOwh/QPns18AAsgf2oRpW
	fQZIaLrfNt7DFeLpmXN0+3Hjt353ug3SK0G1017yj+b2TfILzeci70SSRMpC0z9dpGKTN4ixqIh
	sCc2orxcz6YyGJ5uHT1TPzD6jOzwq6sxmdYDAzIw==
X-Received: by 2002:a05:690e:1c1f:b0:680:2dbf:4f0 with SMTP id
 956f58d0204a3-6805eaab753mr698957d50.1.1797069086680; Sat, 12 Dec 2026
 01:51:26 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 04:51:26 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 04:51:26 -0500
X-Gm-Features: Aa3M54pKtOGZTXCQEYVH8oUrQPM1sGJ1rzkeZr3pByhRTTLIIu0LoeGHFwXyRiM
Message-ID: <CADaX-_Z6G+kN27BXVMye82vaXn3RmrXe4KPt5jjnATa4ZtvPvA@mail.gmail.com>
Subject: [PATCH] ima: do not trust the digest size returned by pkcs7_get_digest()
To: zohar@linux.ibm.com, roberto.sassu@huawei.com, dmitry.kasatkin@gmail.com
Cc: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win, ampr.mhd@gmail.com, 
	eric.snowberg@oracle.com, bmeneg@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

ima_collect_modsig() ignores the return value of pkcs7_get_digest() and
stores whatever size it reports.  For an ML-DSA signer with signed
attributes pkcs7_get_digest() returns the whole attribute set, whose
length comes from the file, and ima_eventdigest_init_common() then
copies it into a fixed 201-byte stack buffer when the template has the
'd-modsig' field.  The measurement is taken before the signature is
appraised, so no valid signature is needed.

Accept the digest only when the call succeeded and its size matches the
reported hash algorithm; otherwise leave the modsig without a digest,
as already happens when pkcs7_get_digest() fails.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself")
Cc: stable@vger.kernel.org # v7.0+
Assisted-by: LLM
Signed-off-by: Gy=C3=B6rgy Bolyki <bolyki@bolyki.eu>
---
This bounds the digest IMA accepts from pkcs7_get_digest(), so the stack
overflow in ima_eventdigest_init_common() is closed on the IMA side
whatever pkcs7_get_digest() returns. It is meant to sit alongside the
messageDigest fix David is preparing for pkcs7, not replace it. Tested
under UML with KASAN on mainline 0fbf78feb38a: the reproducer from my
earlier report gives a stack-out-of-bounds in
ima_eventdigest_init_common() without it and nothing with this patch
alone applied.

Also, my reply of 10 Dec on this thread went out as HTML and was
rejected by the lists; it only reached Muhammad and David.

diff --git a/security/integrity/ima/ima_modsig.c
b/security/integrity/ima/ima_modsig.c
index 632c746fd..d8d8c1254 100644
--- a/security/integrity/ima/ima_modsig.c
+++ b/security/integrity/ima/ima_modsig.c
@@ -114,6 +114,19 @@ void ima_collect_modsig(struct modsig *modsig,
const void *buf, loff_t size)
 	/* Ask the PKCS7 code to calculate the file hash. */
 	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 			      &modsig->digest_size, &modsig->hash_algo);
+
+	/*
+	 * The 'd-modsig' template field and the blacklist check expect a real
+	 * digest.  Do not trust the size reported by the PKCS#7 code: drop
+	 * anything that is not exactly one digest of the reported algorithm.
+	 */
+	if (rc || modsig->hash_algo >=3D HASH_ALGO__LAST ||
+	    modsig->digest_size !=3D hash_digest_size[modsig->hash_algo]) {
+		pr_notice_once("modsig digest unavailable or malformed\n");
+		modsig->digest =3D NULL;
+		modsig->digest_size =3D 0;
+		modsig->hash_algo =3D HASH_ALGO__LAST;
+	}
 }

 int ima_modsig_verify(struct key *keyring, const struct modsig *modsig)
