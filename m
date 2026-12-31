Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702483;
	b=h0xz8OGjdBBFrtv0TGtkDotr1cWKpPU9JSxJAh5LrbK3AurIJvvv1ShNqcUenR1qLQO6
	 0DqVOmDM8uxlvwU6935OinQweBsRdjrV2DgM8By4C+6qxEVUObnoAaaW9nVGoegYe5BjW
	 WcCWCtDVKTQBKLUVJXYqICO4iHlyKS313VJv93mWYDMfzaXJH6qFN0JPld+51Z1ju82C3
	 A4i45LRwnAkOgNZjGtSK43Zi9gIlXs4tLKvFRrJ5fYP1f4FqJpt9497XzGlSguP0pHFwl
	 kyWUUAJ9Vs97HCX/YfNaZ4Wa4jkW15G1niBQCewCktxzNuhFK1XIN8Lh3X4kJ2tLD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LR+BPr5Zgh/cHp+WExTFhnuCjZTb1tgVl0nA2T+cYkE=;
	b=rKA1GKcMo9X1UL28/sU47q+1IFTE5Y/A3/bPl9+tIqGR56M561DQrLEa34iWpM4HmL4u
	 KeXJVnuysjQZsVhVuvClkt32KHloZcanvSYmUB4eSscFmf9Y73bnocF8SJX+evUwUt9pd
	 EFCKgg0URwnVgbYDdbUy4ofsfvHDS58DMMRXunIsaVSjbLKlRZbKdhCCQBKekuM9LDr1X
	 uHbWM1lhGT7a5HKpVARE7cKDY9v6r7SDksbms5yV8yevB+Uy3Cuq9aoMncTr4OjUtJY3O
	 xTo+vKMD2sTKLEUgOkgLfDjhpPIUoCOP3ZFblykaMtc73vg9e6spcC0pWRS/BjFqFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuiSJcDG;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42E4606A31F
	for <keyrings@vger.kernel.org>; Thu, 31 Dec 2026 07:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuiSJcDG
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7244a79e1so12818955ad.1
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 23:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702482; x=1799307282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LR+BPr5Zgh/cHp+WExTFhnuCjZTb1tgVl0nA2T+cYkE=;
        b=NuiSJcDGI9YsmwCWYD96ydKly+IcSNckldopGK94gCTMTlegUS3MqBzVXl/kNy98Fb
         4UIihvlrVPeTR483qQJT6S54OkYPqpS455R46VK0OWuyr5ijl5bb1vDIRDk7YWjubRZD
         FnvJf9HBbzczAALoOD79ZtZoC0J7fp7ULuC7Hw48hKsUOA/ksoszm6G1rA1IeIbQb6cj
         CZyUFNVcG2HBw20fphgP/+DgPIsObKNb9FX4pTc9gfVS1AuK14ucy26vBgN314jxI5Re
         XtEcvLR9ooqEH0+wytfayrjy5am66F+uZrdPY3+h9DCeJYcgFbUE8UXuaAWWcU7+Qpo5
         3JcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702482; x=1799307282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LR+BPr5Zgh/cHp+WExTFhnuCjZTb1tgVl0nA2T+cYkE=;
        b=zdnUJRfUh1qhvdMQR4KzyxXR1SRja/krSQccScIi2pfIvO7gkiswlifje3tA22giM9
         aI3QeJLB4NpAlWqbUlnb+YuUfKMQx2bnncXeUQzJ/GoZ42gbDHo9NY8b5ow2ynxqMceC
         dXpRXAH3TLpG1YPhJPGF55QSQW6ANwJ3Pd/J2f6zUKU18wVPBt84JD+t33p98fIw+ZfJ
         OwKR6yWQ6/TvwW9c2IJNxMoqM30/0fjHnAn9wRhtZSRn81ForM+06GoWlOeVpk5Jg4za
         GtszaEANB/aFsI4cLvgKh8/BSLNO8YcyjyWQdqExNHvsghrT1cet3vtkygqeqmnie2bs
         eK5Q==
X-Forwarded-Encrypted: i=1; AL+hErEZGEeTbRBF6TD55Iy7ZulTUIAwY1L6nK8J+xcLOPlmriSbk22ZlWpvDM95q0sEAo2vOEKbZLESVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGckXb16xl5MjKSan521eIoe4qpUbmdfotHQUZNQnBZX8yipOdM
	PoeD5hi3x/bj761YN3/ad8RMf+glSNTpgx777Vab+qnZ8jD9gCzMrNSI
X-Gm-Gg: AZFdTZfUR1G2Au75lMxXzGnOUU6tecLA0ZVKOnulqZ4cjeRhp17Q7dckBP1ocaksroV
	w/pDZMSIfHEpvStnniCSpcMySjumDkbwiYRWyqCQW01p+Xc04uPKsX9urGa5FBH2fpVO9AQU95V
	YoAt2RTEa7dB7OQr69bgDOuBTD2dtKQiINXbDcKuZDDRvynfj6ARVno6TQUPcIm15ov8cfkqfMi
	54MbQTSnTHozaj23H6TlOQ32zfrMfwFXo7o6MtqY6PbzHDEtsCB8TeYR3xqCE/83SCKQ7jmnGVN
	88CWO7Syj9v6jYKWXeBwG4OGoRM/7cVY9d7tPV0pKjDdTR+TkDPplK61bFNyLCoSSyS9WUGOxQP
	EMbDEnreVfYr/018MjvNtwcx0ElTSZDE/lQwOgxcIvu1d42EUHjID7il7Oiqs/48dO0McxRrkPc
	xbfm7IaMucP7RtbGfo2BzYNW8DMo+qqN8aCOFlQqgjM82noBfK0eO5T7XzRbmNin1HFk/NXQOj4
	t8lG0Dxmp21/JHZeVkXOGKISV+i7LUlNJ39VJ3Ci0VX79hS4DsizG6AY78GBqZ65eyx+DOwLVD+
	Ha+a0T6YbVMsfmBHGHVsyRpz7A5TPaMv2RMt5K1P9w0YiUY=
X-Received: by 2002:a17:902:c952:b0:2f5:8b74:47ad with SMTP id d9443c01a7336-2f7722ef803mr392153695ad.3.1798702482184;
        Wed, 30 Dec 2026 23:34:42 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm171869415ad.5.2026.12.30.23.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:34:41 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stefan Berger <stefanb@linux.ibm.com>,
	linux-crypto@vger.kernel.org,
	keyrings@vger.kernel.org
Subject: [PATCH 1/2] crypto: ecdsa - Reject empty digests in ecdsa_verify()
Date: Thu, 31 Dec 2026 15:34:33 +0800
Message-ID: <20261231073434.3134071-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231073434.3134071-1-wirsbf@gmail.com>
References: <20261231073434.3134071-1-wirsbf@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ecdsa_verify() does not check for a NULL or zero-length digest before
calling ecc_digits_from_bytes(). When dlen is 0, bufsize is clamped to 0
and ecc_digits_from_bytes() zero-fills the internal hash array instead of
rejecting the input, causing signature verification to proceed against a
zero hash scalar.

Reject !digest || !dlen with -EINVAL in ecdsa_verify().

This issue was identified with AI-assisted code review and verified by
the author in a KVM guest using both keyctl(KEYCTL_PKEY_VERIFY) and
PKCS#7 module signature verification tests.

Fixes: 4e6602916bc6 ("crypto: ecdsa - Add support for ECDSA signature verification")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 crypto/ecdsa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/ecdsa.c b/crypto/ecdsa.c
index ce8e43648..257327e6b 100644
--- a/crypto/ecdsa.c
+++ b/crypto/ecdsa.c
@@ -75,7 +75,7 @@ static int ecdsa_verify(struct crypto_sig *tfm,
 	if (unlikely(!ctx->pub_key_set))
 		return -EINVAL;
 
-	if (slen != sizeof(*sig))
+	if (slen != sizeof(*sig) || !digest || !dlen)
 		return -EINVAL;
 
 	if (bufsize > dlen)
-- 
2.98.0

