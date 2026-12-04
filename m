Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373478;
	b=eXymRwU2WkFIYS82rv9BBCnyT/PwhRSdn0xFD9bnM/AWLNUEYXJcFU9z2+pY9MFHUUdU
	 6S35w3Wre+yD89px9x7JAywSEUm27SjV2xSCunHeIV7SosBPkKoMZRr7MMKO5MS8F80gN
	 7IIt5ObQ5nvC6irVyapY0mUlxwkBp//F+r5sCVmXjMlgXGVPJcTgrdoPiJrF4uHwq1MbO
	 9F/OEhcpkSD2ID/Z4+aGh+18UsV5Tt85W0F7ptvVnbBnQmMhaK0EAPSUfHbbdeA89XdCl
	 b0+/ZFdFC32jywgvtv3KzMVUtxNbnMfPE0fTA+h8L9yeCux5kpJLwvlw1dmurcZGcVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
	b=eldPaukRJRCb2ubqHXZa0RgzjobBQLhTDgSIae6euDTdmh+KHnX1KDy+T6O29SXOPGMI
	 dzja1tGMr6rKLQ/fY2T7fH4158wihQMssl2EGk2zirdfrPudIv8O/Iofzd8KdwCSHcQuH
	 cNk1gs9fZP/y+PpvTdk4NQzVSFPSna0NFfRpPTB6f7rS3H6NjtzFPtp7OiAhxsUeHXZ6J
	 fCWKR/upKj4Gp1JHpk9zrB2IZWQhS86/sPXc+X7pJEA2yfOAKxyBH6Ha+mmBJmvgGBMIm
	 SRq2Xf43GuuqNBvmHj6bQ6hzl+XcVjGDEXGDjqLWJQrTCTtp0LJDCu6mCcsO+tA1esA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EiMlJohy;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBD5606A338
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBD5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EiMlJohy
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1203204f8f.1
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 00:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373469; x=1796978269; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=EiMlJohyDusxmLWBuufdX5hmGoxXPzslEfi8nUS7psDyVGnBLFQdMomE2QyYmhogkJ
         mGw+UiIQptaFgZ0ZktGeb4BX1zy0yexjHPH3fCFwcbXED71OaxApeDeRYoDahZWU2dfO
         kpSw9HxUZwbc60NBFI8pmZUWXONwkENLxUIz/pFmK/A10XODK94kt06s31zEKZpfHeY1
         iZfQAGPfGv73/eg48qhRyGxHU8wTldbxZHk7cQD+8q4ziPvAkSNI8zplHqoea5SAQa/q
         GES6rGz1EJn0Vmqd6IGoG9p0CiksfXid+WHh9xyf7uixRQij8fBKrFy+fOWLQoJm/aNg
         6wrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373469; x=1796978269;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=HlOKxk9CMODLgFwbNojdB6bg2cGnN29WCDwI7dyWQBdvEioY7CHzgVKiD1FuL1g+BA
         qHngHRtMQgB2CoQR9/dl0qS2bvQsFDsUcJYnRbWbm74s7Tdh1Smy8QJhT2B5jeefXv/r
         aaLhNmM5Bvt6q6xYGv3//uf1zyoppowqEA+BiyumgfmbX/oNaA6h8VIfuonTpaf1zKOA
         mwxQnnR4XAEXklmjvY5hkA1hwSU/+s0GTMl3k3EpnVYSScngQvFdvrUzK9iK7eq0dCqi
         XqiPhUfmXXQPAf6tu83+pRyy84EKE7z2bz0457v1kVSpnZxTAsU2xRA5sSKzlnFLhVdI
         Xm6Q==
X-Forwarded-Encrypted: i=1; AL+hErG+NVKagT/Za5A0FfFMkFroLsIe37jhNjl8oDjxzi/B1tbii/fwR6G/2IEjt2/qDo0M0TJbhSb5DQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8UWfwFb36DFOTcB3f9jF1mwOO5+ghp1ssM4BS+uClOCo5Vg86K
	Dr+UYpZvp+dtikyieHqdg8GE96HpOXcq0H+qaly6MHKQxgJ4TuMEHHU+y1iN0ppKL2U=
X-Gm-Gg: AZFdTZdHcJ1fKIcmYGCB4eAJ20emnhLb8C2fpqV9/hk3PWpJaEUvle3K4YmARbFumu9
	kHkIdj1NI9nh0POzRkgk7KCmW9u67iXxh3ndK+Eq5QmISUuabOluYpeyvCTSK933dB0n/I+Zndv
	YcjLqAMxfjV0q2g4qJ4G20mUha0fMV7nPUQ/mI2I6EZ/b4thIH0TNUmNZWJLNv/DTPrVtJPuRz4
	mE+DMXmCxw+bFHSRrwkLynryyUzaQvHY6aE+fnv1/60jSG9jmuXiGemobeUsYZoI9HCw3lvwSf7
	4V6Zqbb9SJod6GXiMinOF6yO838RHfynS/8C6XaWS48ww9JnEmBO2RQ0t1rOQP+ih885eRQQV/k
	H70ymvEeQUHhqVMRBhiXzmppkMArnHolgGb/dvFhGxy8vwopTXU1UsOhr9nRbdF4ee9xSk6EsP6
	M3YkfhSZMCbRevlyw2BHAIMWVEoAaaZe1Yi/jDG7IN9jNkRAaXxi//DdMnhf3Zk1fi4rHJ4A0Qs
	YHeRsNSqF0bfH/jQnlcljsaHOqwI319VscP5DK/M8RSF/I1gHZtduaokfMy8Zuc/jxzD0+gBC7g
	Joz0Z5irztZgUXMVr7E=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr25143365e9.0.1796373469209;
        Fri, 04 Dec 2026 00:37:49 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm3032155e9.0.2026.12.04.00.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:48 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:37 +0300
Subject: [PATCH 1/4] crypto: rsassa-pkcs1 - Fix check for no hash prefix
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
Message-Id: <20261204-crypto_trivial-v1-1-9e0865f6d9ff@pereq.eu>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
In-Reply-To: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Joy Latten <latten@austin.ibm.com>, 
 David Howells <dhowells@redhat.com>, Robbie Harwood <rharwood@redhat.com>, 
 Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The test:

	if (p->data == hash_prefix_none)
		return false;

is supposed to test if we don't have a hash prefix.  However it
doesn't work since hash_prefix_none[] is a zero length array and the
compiler puts it next to something else.  Where it goes exactly
depends on the compiler and the features.  But, for example, if you
are using GCC with the -fno-toplevel-reorder it will be the same
address as hash_prefix_md5[] and md5 hashes accidentally return early.

Test for if "p->size" instead.

We still verify the whole digest so this doesn't have any real security
impact.

Fixes: a03a728e377a ("crypto: rsassa-pkcs1 - Reinstate support for legacy protocols")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/rsassa-pkcs1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/rsassa-pkcs1.c b/crypto/rsassa-pkcs1.c
index 39137476ce81..fc91afbc7fee 100644
--- a/crypto/rsassa-pkcs1.c
+++ b/crypto/rsassa-pkcs1.c
@@ -130,7 +130,7 @@ static bool rsassa_pkcs1_invalid_hash_len(unsigned int len,
 	 * do not prepend a Full Hash Prefix to the hash.  In that case,
 	 * the size of the Full Hash Prefix is zero.
 	 */
-	if (p->data == hash_prefix_none)
+	if (!p->size)
 		return false;
 
 	/*

-- 
2.53.0

