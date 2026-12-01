Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113361;
	b=G2Epi6RuxAqLwcAvlvfKGrziLADUv2Q3Vq+JTTZPVLW0/FE09JBdEBZY+eJwIFGJmxSN
	 onerqIYzxbwTKlURN96WhjuwaPh4Kig8QO3abod29rMeMXCQd8pMfssWGI/eHoJeJSIpQ
	 ku4xOi9gWSZU3G3Mo4kpboDV1UTCbkOAyFa6spxBg4S1uIDQeSBHgQmZHMWTlQfVq1BAo
	 wOcyv7G3oXtA0vALdDqpEqtJxpPS0H3BWMfE92yLVR5lxZdBiUOCImtm6pDifd1kLRbzO
	 pt0bFAywtnTM7T8Dm2lYsMeTUbN7mXWrfaqxQCA8SODIudH9MDN4acjCZ8/iwosx2dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
	b=DWlGuWGBIQGg0I5Lp0L+J8F1QyEqvMnViW1d/eChIOJCSrZf2Yjj/9TDWvodbqr5nMTk
	 E5wSeLfPP5G3Jiw3vN3VQJvdwXiIqH0zMvvCm6//QYYO3vbCMCbhPC3O2KskDOPJ9ADGI
	 L9ZaFa9I6csZ95m7vAKQ6twnuzZTBpVPP2SLROo4HZ9F66yd+5Ch7A6j+ehBo3IgFZ1VR
	 KBHM1oFx+hURvguzLus5rRoeKe77uQXC+aCy+9SoGSKCz+Dky9ahkO1tbkCrQH0BqyBsw
	 3JJzbWyy0w81YUllpKE3B/FZfIN4bJ/S5iWvDqymg8lnSwkPeEpmuQRxj3hgWarjkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FWyJBUCz;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A950606A31A
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A950606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FWyJBUCz
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so106284065e9.0
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113360; x=1796718160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
        b=FWyJBUCzLp3uZq7IfewA+j7g22e6N8RxXk0kT7iC4bOeTAvKDn8pIhPdfnVqFVL+Y4
         JihROhWdQ8oEY201tzc7XRmP2SFAJZy4zHBORCXbEzqK+LKI07Gien73h/aaW1slwRpq
         6FR83hUBySOscvx2kuXi+Z8D+RMsGq+ho7LYolchLbneUxzzpEviYLtQ6mUI/6hniRFw
         gRbLPgG+i4egRcXbNbmtVomFC6dy2CZT91ecjISi0nAyJzMwSy8KNpa9i5gFzTdxprtm
         gsjuxuFmHecK7nj30w8hfb0tT+QOcdbZflkV0o1QYC/G/7ptv8cqrsoymH6m3AakCW9R
         OgTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113360; x=1796718160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
        b=e8ExwZ1BQekJONxzM5veHS18djd7qBQ61cbY5tNLHEDld/pdDiYJiP+3cl9GKy3wdB
         RxOzdndUg7bicy4sKjJR6vBRiCLecBlik/Ab8AZwsmwTIKIFbTl7nAOrKqdMKEfjDR0b
         N6kTt830bwqBU7R9ddKWTbGOiiVuku42w8pjf0sjmoyLo8SDCGW68i12/W0t1vsDwH8U
         Sk23MRZ9OGFqcQlDwljpQ1k/rOXFwKS9mB+wvwSPhsEjKbfBEW6n2i/3ObhWNcleYBjK
         ruzCtNWqlrT0Ij2nVuBu0YYIxdqExQbIyVaavFwmBbGyns3DU7ZZu1z2AZ8gk2UANsGP
         G73g==
X-Forwarded-Encrypted: i=1; AL+hErF9h3t8ls4GfXxtwiyRlTbxKI8XV6zvUhFiiqn4bClRCsku1/4wEc7ALKriG0VpTpBh+VzmB2hv5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/AXDmRpJPo0S2iGwGuLL9hsOZKjUP62l0IB+GO8yHVPsdp5N4y
	X2fDs6DBevE5GQAfr1h3x5qhBnlPuRDAnmiigbUwdhDuhvRnCWM+Ib/ZkBsaYqs5kEbWfgSdmvm
	1VZjKgFjpYA==
X-Gm-Gg: AZFdTZcP/upzjOgdZn97vXghRm4b5c6bvSyo7nvQYIZgtpIKvGcLc8FfnzHGub6YzUQ
	JJn6Y0g1btPbPxD+LZtjeC5yMNzBV3cg3EnB+ByDa4WqD1OcMwIe/u0decycqENd3EelnKJBH9l
	BKAsddTWMzxZlxog+W6RggO3b7UeZldcRwuIxFDJdqAisqzHKNfQkEbvp1Tu0ocCco1NxKso24T
	yYplW6m5dz07zybrXQux7HCXg/S2ViYWY/r9pCGDGQEduNfGBUiSh9/Xut7v50NJ6XqmVR25nbd
	NqjC65VpHFOCvLYi969LoQwUstwDqoIxakxp5dWuy0CGtRPtMv+7UajcIO/MLqSCQOm2mYRth9S
	ZE5JkrSIxe6FrlunoJgMi5OnKJ8rgYgA6O7ZCFwKMzjA6OFvU34JUYMG+CXUi+JcgRvwS48yCUg
	jrbVyjgxu+CsYlvhhgPLXIqaw1dit1phKBQjlS+XELdNHBmtrWC0k47nM+dhUIkmdPGWXli8VSi
	c03imkntVUjFmfZFSdC3NMA7zfbeD1FN3vAPJv0Btbq78c9H6EbGEtKASU+SNF4qB1fgN2xN7cN
	W0bOdqMm2kkhzVYTAjQ=
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr714257855e9.34.1796113359465;
        Tue, 01 Dec 2026 00:22:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm959027125e9.1.2026.12.01.00.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:39 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:27 +0300
Subject: [PATCH 1/5] pkcs7: Don't trust a blacklisted certificate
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
Message-Id: <20261201-pkcs7-v1-1-ace9edcd1a53@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

If you have a signed module but the signature is blacklisted then it
shouldn't load unless you have a second valid signature.  The bug
here is that an attacker can load the module by adding a SignerInfo
that names a certificate which isn't in the message, with random bytes
as the signature.

The problem is that pkcs7_verify() checks for the blacklist but it
relies on pkcs7_validate_trust() to check if the nonsense signature
is valid.  But pkcs7_validate_trust() says that the blacklisted signature
is in the accepted list and accepts it.

Make pkcs7_validate_trust_one() reject a blacklisted SignerInfo.

Fixes: 03bb79315ddc ("PKCS#7: Handle blacklisted certificates")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_trust.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 9a87c34ed173..7f8b80c8488a 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -30,6 +30,11 @@ static int pkcs7_validate_trust_one(struct pkcs7_message *pkcs7,
 
 	kenter(",%u,", sinfo->index);
 
+	if (sinfo->blacklisted) {
+		kleave(" = -ENOKEY [blacklisted]");
+		return -ENOKEY;
+	}
+
 	if (sinfo->unsupported_crypto) {
 		kleave(" = -ENOPKG [cached]");
 		return -ENOPKG;

-- 
2.53.0

