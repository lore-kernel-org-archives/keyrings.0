Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113370;
	b=BZwkW3ocbLk7/h1eAb9W080qpyxYFJpafOdtxMBBcncC7I3ffffs4KgqSnaC7Pwkoy4F
	 W1fOMK0mQ2jnWeMN7uiVGLx1BWwCDKKvOg8Ox5RB6/eHmKv0uIb4FiVd0DrBxxMpLG4kG
	 WL5htYpLXyP/tmeUVpiyOD8moTc9s4RliYpVkHxI0tMLVFkn16e/4amujoKckfLS6sxe5
	 GqJ81G7wNCeVyFbFdpn3tCjJGtzxfTUT5OmSuJ3vJrfrSB+AyT2vPorjP20/fcY8mDfDe
	 TBoH404zqNJ+8IVG998Kx351s73qpgJIhJ1w4ZUMENJOqEPtOZWVMxLpXrnpIXzFEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=L4/YT3ZSrhVG9TY9KS4/Jb7GseVU4QOh/Eg7I9Jd6wE=;
	b=o5Ih5cmB+3fydXZLOMQ9wOlQNc6fbb654OPVQaIZupsvYwt1U8RTyd4bvTXrvdC8YsRU
	 N5R3Xm3WO7CLdV/1XPXv2u7stnHUq/U4mmW9ZzItEm8VOtEAOGVZdlo9z9FZ6587CrRFw
	 RcOmMq0EFee3C+pcCWo+Iui1nspxqsY22Xwj8eonL54BR4CWtSe/tWbO3heHMxVmsHTGK
	 k9E0SwhWM3x1wz5x7QcB3VGZ2AFk95zM4zJ82Cf8m3WGMKaiQgkkGJ1yOpOFibT9HKCy5
	 v/8EOEE7s75uJ6S+bQIJBeSe2IJzVTDLgtw/UqOsxegtu+loTRNouAzACA+Ry6mPJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GjPlGE1a;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA17606A327
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 08:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA17606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GjPlGE1a
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso88179325e9.0
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 00:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113368; x=1796718168; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4/YT3ZSrhVG9TY9KS4/Jb7GseVU4QOh/Eg7I9Jd6wE=;
        b=GjPlGE1aFb3p3z4CjuzMrN/qOn9xVeWAvX2nO7Zc2icD+EJ5MOt5/mI1symGk+DVJf
         PKXgwXStKMPA7VN0H3jjNNr1HNNoCYjMOf4iJlIQ4PUaezU/IAVbW0Ubeivq+CoLaQL+
         EMFkiSfK+utgzyZ37IE83XCaXSAvFri5+lLrdDbZP1kS+SEJT7xJ9BgzNPyrtFd+Ax67
         FBNOmkaAXt8O6XpWmG1jtusZfebROLmggY9KfjUfjNKM6J5w5WElq7QVssGHptsqQrR6
         qhEZlIcvC10jdvcfRVfxJMqh1TUKBAZMDfBTUELOnPjoQDGasVG26t+VolL68f6kGWVL
         Ixbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113368; x=1796718168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4/YT3ZSrhVG9TY9KS4/Jb7GseVU4QOh/Eg7I9Jd6wE=;
        b=ljXpoZcuJYuc/SdFE//myxMlTTMFfPFCwhXl9ym3GzwCgdbzKfag4B1Hryzcqtd6mA
         KDG7j9czWAQwdZ6R+gl2o9ACg7tJBZ58wE8CEbDRP+KexgdAaUh2ZovqmKOEh5CavqbH
         SLwLT7wP+R08TMBwIEjz1Vkl42OFWeFb++Hu5yQ5RPON9Rwbd0Wr3HpEzPbQSxxNNDaA
         AEjwEzhKhKFYbfRvERrjQjPfWY6Eu3WJ256/mUjjk6EXJz4vm9bhPb4sWbOJx2yCUwY3
         rtq3mzpNZtoBTn/zm2AuFLsQf7I2SEAS1MX+579uwj1o9pWUn18Sv3xo3I6Pj5/5Gpz4
         BLNA==
X-Forwarded-Encrypted: i=1; AL+hErGqlzPpL/2dstLzK9jX1Ki+pB5K8YqH8itQdcuUgfv2JX3PnC2T/buwftmr48os3VRY/eeZrOw27w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/C5p18oxMSlDsqtm9HsQE7GGL6Y+kf/QgD4KzSbjiDKc+xHgEs
	F7WGF2uWvAZoza3q8xpc8+IguWNmxwy2hlHvEYHnH+Jt7OVFLmONkWR4LBtkDTHLxA8=
X-Gm-Gg: AZFdTZfPlsZd3DcI635K4JRtyKx6W7TjMA/CkTEFAE4VieI8D58DnnUiXdVbDnKjS7a
	L+n3GfbDfL9D2jq+G8mrTBNvQ2Nlk+r712JTSIKomAUzIwb1zXYTbeqUnM/zTfu9l8wPe3qRfxu
	XCcW69uarPA47/YzCY7NCrZGWxqS7fh1iuUmAuRYkIlmuUbOpLkRc/EdkAO/HF1jgknGkpgtK8T
	AwLwN7UdXRY8F11bKVXjbPfA87srAY00ucSXrTIB63vu1rdaIDSYtaeAHCfOGK8WBFgHJ737uaW
	CRbaGWuU6syI1CzoXKVDbwvTdxxywTP9BkbQ3u6mawSrunAGQGYeQdEw4BjJIeYmRPNRSjyawXt
	g1eORAcC0Ztxo+PALsvhQI4TzZu0gryvi7sNpAztNdmktukHUn88hGTh8qg7qXCVbTA9MPy7TfU
	qJplNZTW9AmICcbF/ZiK4/sjbJsD/n3DJ6dEYhSYFaDa45enQgA8zTPH5DmOkhKbu8/Xb4+cOzC
	or2WkynzWwPoM2B/Aon+BcvhI8PgIuQzylRR1liNskcZciDztd47zZ9YlXUUsnb1mHCSGWpNdF5
	pb7w7PzpJirD/k8CTEg=
X-Received: by 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr763490845e9.35.1796113368266;
        Tue, 01 Dec 2026 00:22:48 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1226857265e9.6.2026.12.01.00.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:47 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:30 +0300
Subject: [PATCH 4/5] pkcs7: Reset the signer identifier fields and check
 them
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-pkcs7-v1-4-ace9edcd1a53@pereq.eu>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
In-Reply-To: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Woodhouse <dwmw2@infradead.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
 Eric Snowberg <eric.snowberg@oracle.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This bug isn't very serious.

The SignerInfo can be either version 1 or version 3.  For version 1
we use ->raw_serial and ->raw_issuer.  For version 3 we use
->raw_skid.  The problem is that these fields are not cleared at the
start so we could accidentally use whatever was put there by the
previous caller.

Clear the fields in pkcs7_note_signerinfo_version(), which is called
at the start of each SignerInfo.  Add a check in pkcs7_note_signed_info()
to ensure that the fields are set correctly.

The malformed packets would eventually fail anyway so the impact of
this bug is minimal.  The difference is that now we return -EBADMSG
instead of -EINVAL or -EKEYREJECTED.

Fixes: 60d65cacd7c2 ("PKCS#7: Support CMS messages also [RFC5652]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..b95205ede202 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -400,6 +400,13 @@ int pkcs7_note_signerinfo_version(void *context, size_t hdrlen,
 	struct pkcs7_parse_context *ctx = context;
 	unsigned version;
 
+	ctx->raw_serial = NULL;
+	ctx->raw_serial_size = 0;
+	ctx->raw_issuer = NULL;
+	ctx->raw_issuer_size = 0;
+	ctx->raw_skid = NULL;
+	ctx->raw_skid_size = 0;
+
 	if (vlen != 1)
 		goto unsupported;
 
@@ -714,6 +721,13 @@ int pkcs7_note_signed_info(void *context, size_t hdrlen,
 		return -EBADMSG;
 	}
 
+	/* The sid must be of the form that the version calls for */
+	if (ctx->expect_skid ? !ctx->raw_skid_size :
+			       !ctx->raw_serial || !ctx->raw_issuer) {
+		pr_warn("SignerInfo sid does not match its version\n");
+		return -EBADMSG;
+	}
+
 	/* Generate cert issuer + serial number key ID */
 	if (!ctx->expect_skid) {
 		kid = asymmetric_key_generate_id(ctx->raw_serial,

-- 
2.53.0

