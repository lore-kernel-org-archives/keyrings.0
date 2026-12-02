Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216974;
	b=q5VRfkyb82zJgeZYGHVTJg2PeJNGxxD/LCUwZzkIDuFHvQ2YSWjmW/FUCocjaVl73ClP
	 nMKBAjtTz1j3O98AfKWlQFGJtF6xmLkCANE1gNQANgT0j2Tw+EYB7oGbIE1pznenzEGJF
	 B98EUtCr/AE20LsfhV0crBCvJYZ35QUzIg39RKC1MZiddT2Cwm717POh+gF3xr3GC/PqG
	 18FbUmleciPikUQ+2+q1g1ROI+RUdSkyU5Jh+Vp0FXnq5plSycgyDRtk4Qre9q7uu7sq0
	 hbENNILiey2T9a4OPslyaREQi4jCFOc5ObcxvKb0FE+5Eu/hk5iDLb8U97QA3WIONNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=D3SvUhzXKxJMzPUAKLyUUo+wC51mJdqTNO1MdHkGdYw=;
	b=CFxjWXksQ5WKkn+HU/q2nAZHUreZ5Qz1/qz+spYbSBB9q8qL4DH9hmdQhmtRjxylTQNA
	 +C1XiVPuhoqS/NGQ7HMXdIv3vbsEL8MjSJTAWrnZH/6lUyCQtACTdTmVpB16I9Gg+JNGp
	 ERpPJ9WaA63GcG+PSaeUB5I/jvE3DzkBvaJtlHA7LbjIjU1GUCl8yH/MByNQTJZSSkF+Q
	 iznhQ5VNxEk9lbMb7xAl2mCgK7s4ohLldYgW6HCpBkXfvjx3i6mtYlIow3wNRkaI+VBoO
	 fsv6Blr/z3i26FPiIHue41xIBuhgVUnR9aDijUVIL/p3ILzr372eT797Fk9FpHWs9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="A3U0QzK/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC32606A323
	for <keyrings@vger.kernel.org>; Wed,  2 Dec 2026 13:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC32606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=A3U0QzK/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10851306f8f.1
        for <keyrings@vger.kernel.org>; Wed, 02 Dec 2026 05:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796216973; x=1796821773; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D3SvUhzXKxJMzPUAKLyUUo+wC51mJdqTNO1MdHkGdYw=;
        b=A3U0QzK/H56mfp2Lqu6LyXShyu0prstVYC7MBFYnw2tqNC2IJ7gSqboja5Jbx2jK/T
         KzKH/stnfqqJmI9QacwYpjYSYoDkuoJvlbiXxlARfCmqkSy2ACr5vAWO9zK4LXYr7lm/
         qyJAa/vO+PRqxrlEM4TxXx0bxKAo3gyVJTfBOiZAZW/6rIR1JkBAKzOtGL15hdOCiGaV
         mf19B5DAmgNHfUA/YNR/U3cBs7djRqsef1E/5u7KEm/k+fsF3qBVHWLC5pV4cPtULHxa
         pGNgKE1SU5SUySdqF4LqIiiYLnOP61GcjpSJ9dWGZ5rmbdEVtMqItDKx7N7CCk4Osp85
         XQeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216973; x=1796821773;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D3SvUhzXKxJMzPUAKLyUUo+wC51mJdqTNO1MdHkGdYw=;
        b=QKYbwd8uEvXqpCajjGRCVIOpnPIGwklg32omZQT+eRa9NyzES749HVzPedormMAbSK
         Wv0bCj6UlDp7SGlN3ZquGGz9QNTNtmunYvKbRWP2gGJ3ixMlZTyLpqIZTP3jEUvN5wRq
         0YbXaZP0Azd862EodTJejvkFX8Ow46rVNFsI9ohm/BrxzWYLe7kOTZaJ3nFUIZdX8ZbL
         7wQMhjqeWPvRKXOQZfPie1Qc7l6NzMHWxJVrWaVq6lSVhINDOrn51Ou9PrMWrM5woyfS
         bxvToQIhHF7Kpdcj4z6IR5EiiGUVHxWRNBFfW6sN3rZ6tmFK5AsWMWjeZD948zkJlI/a
         6C+A==
X-Forwarded-Encrypted: i=1; AL+hErHpfJBMDdn0Alstfd0iipGvfWyWnXn3xLx5W2ub1tUB3gBi6DhofxOM0Efotq4aBZykHFCe60ljpA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8tnh+bNKs6m8d+0tbH0wiXO0XjqhZbwFW1zxwBD0E6a0R384uB
	BueXV8Lld0ZthbbK63G/3/zA7bJVIecGWQFHMSmWQorJZdSbEQYyJeT6SP/OzpvnEhI=
X-Gm-Gg: AZFdTZdxg5nISPett3tKbIvdl295I5GbHzFNJywBjKPuqmNzHul8s1YVBEGN487plpq
	4fQVdQmi4De9DG3iqZC+8ZfmVbl8LSVydb2jrmdm0gj6E+BjDD/4P/TKnSEGnYZGCwhzcft4rzt
	P3KA1QdK+dZI4fJloDSNEnfcMSdKmN0IOW/1bHIgn33amNuE3xxMIFzXuBVIb2kHQ7G9gRRujPv
	aeDXL87XZskhwsp9ENNbQKt2chJKomZIzReA2EUidJjxEvazv3bxySvIJsfAfu0iJC3MBmZRIhF
	nMg7p6XgEdvxDs6huwDtXjRAKa8Ih6Zfwba/0vHp2sOIkz3sDGPHRx1qfmbKFow7ipRzD8jqUtX
	Q5g5Z7TVRzOumFKx4Z/jg2uoyRdUYuC/GJxzxpi05kiBR0CgD+Q654LLNtWzt8H3N9om+pf0BWL
	JDzBL6EhIjcoWfqMtzKWGSECJkdXJdW9zfRDloeLz6oejOb4vMgyQ2XT0IdVngz+r9LKoiHSHmu
	zKpNhIAI2+QRvDz0G0Kt+LhyblvGtkhUsgsaEa6SMcN1379KPz+k5tyy84BfitaBEsnoS34ubGL
	1rhBrFhQdgBkJoheDuk=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id ffacd0b85a97d-4bcae6f3c91mr35558901f8f.13.1796216972618;
        Wed, 02 Dec 2026 05:09:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm74423550f8f.6.2026.12.02.05.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:09:32 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 16:09:23 +0300
Subject: [PATCH] pkcs7: Reject signed attributes with an indefinite length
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
Message-Id: <20261202-signed_attr-v1-1-f66cc2a3ea6b@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02M0QrCMAxFf2Xk2cLW0Y75KyKSdnHLHqoknQhj/
 26rL74ETu69ZwclYVI4NzsIvVj5kQp0pwbigmkmw1NhsK31XTlGeU403TBnMY5cb0c/eHQ9lMV
 T6M7vr+1y/bFuYaWYq6I2AiqZIJjiUl//shrBcXwAz8Izv5IAAAA=
X-Change-ID: 20261202-signed_attr-5e5329676a53
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

RFC 5652 section 5.3 requires the signed attributes to be DER encoded,
so refuse signed attributes with an indefinite length instead of
digesting them.

Indefinite length attributes always fail in practice anyway since the
length of the attributes is included in the signed bytes.  Also the
kernel truncates away the 00 00 end-of-contents octets.

This patch is about correctness.  It doesn't affect real life.

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..cafb4541e2ae 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -633,6 +633,12 @@ int pkcs7_sig_note_set_of_authattrs(void *context, size_t hdrlen,
 		return -EBADMSG;
 	}
 
+	/* Signed attributes must be DER [RFC5652 5.3]: no indefinite length */
+	if (*((const u8 *)value - hdrlen + 1) == 0x80) {
+		pr_warn("Indefinite-length AuthAttrs not permitted\n");
+		return -EBADMSG;
+	}
+
 	/* We need to switch the 'CONT 0' to a 'SET OF' when we digest */
 	sinfo->authattrs = value - hdrlen;
 	sinfo->authattrs_len = vlen + hdrlen;

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261202-signed_attr-5e5329676a53

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

