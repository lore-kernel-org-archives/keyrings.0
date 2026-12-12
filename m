Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071061;
	b=10zxsm+7IGpH1CpKsb6agfNvXbZT9sVkhaqA9cOv6OEw3PACWGiKZ3/aNK2i9yFxBuXJ
	 jymKXulJZ1hoRyntshKquZPMD/3e4vtmKmCnWWXC67aiIMivOikwCnM8l9fhJXSu1q7da
	 18/skHzkmfSGRqyjHlXRWPu+aHGhcgR2rm66sPpPNApmz8tH1ULpqcAslT9Ihn1H4dTnZ
	 DZRgG3Zhdt7gm97w0UJOoJNXOH8Nt+OlXdy1Ia7R+zVjpli4WOgop4XFW1kUpzXLHlz0t
	 rZKggyKOBNqoWNo9ysYlkfVwXOBAoISEJRCzInSx5tAmRB2M92HnxtUsiZMNR4rDidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+fz2DmYmLGIuFp6rOpjP9YQMNq7mgAxpk5rXhVaCThc=;
	b=OQf7pfSz3jamHNa4TFW7LfH9Qj41OcL7U7/iBe0VsonIaTyJqsWUTjYoEws69DCXzzwe
	 Gv1KXWFoJe7BlWw9KJ6mq0kIK5FDhPrqSanBmSy+GtE6Xh9eYUMDT/j/Oh0KQleykSNGP
	 NdNOkSgZA5lGcRBvvktMitZvSfwaUGcWp1goeSoBvCJ+klRE6GLHzSaPY3rA9kSkh5Mnj
	 nSIQGl6UUWcyomIr+90md76ANMot8tR/6DBJzgw0OwDJ0HzxJ1QbNSk4/kVSMp4wekd//
	 X99nMods6jA9opLRoyZhA/Of5bk8GFOjRzVZUXp/OXr6HPqnVJCAe1mCT5a+0jxBGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=J+ZePiG0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37346606A684
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 10:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37346606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=J+ZePiG0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so12703365e9.3
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 02:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071060; x=1797675860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fz2DmYmLGIuFp6rOpjP9YQMNq7mgAxpk5rXhVaCThc=;
        b=J+ZePiG0cAMhPlJQjB2BI/3XLdQqFCrnbxCRGmwBo6TUXtDDvkZQpjqlTpcwPtrFhu
         PSikSp7V8Lt+47fWnBd9iWaIJX0kK6E4/Hi/ayxaKez5kNA/H2bqYNBIxzFoPT7oen+r
         OM3qABiHrb+vTG+zw1e3S84UbVPLdFpO8bihXk3nRScERvgDYyC1OYGwJijmPFuds+Kw
         urGEdbQ9mzUcgF1yKDKU9qpXEb0/FQFZ5Cg6Y6PbFX/M3/eJhguvBZDIvvnyukKlInw3
         BuU04GAgxNxjMf97jO2wBnGJDmy1guPFQSC4aEL9e6gImiadtEK4DyKZ6qosUNkraaMH
         cvvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071060; x=1797675860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fz2DmYmLGIuFp6rOpjP9YQMNq7mgAxpk5rXhVaCThc=;
        b=RYHOy/nmZk2+ZfEZBRKVWbSWbLpcC7PlsjinidqZ6ohAOgw4JWT11sl62460Fr2njk
         hkx/8g1uAcwjgz1BULxja5JC7TyXi4PKr14KIikXRPatm+/EjAutkoVnj20f8AxqJ2LT
         rwISadT0DBF0EH9pF3O6wtr0TVPN7zp89PBtc2i8AHQwW0zDiH58/c8x78cXCHXWLs/V
         5dT5cHwnsxvPeM7rAiydeJErj/qrz5GZvIAJMf6Wzte27JcNXAZ5CQ5eyAD4tU9k7qS7
         AkqZQfmQTLIwSmu5Pf8gJUa3y+4KA23ldhLv4WRUuBV22OO95KwtH2eX6JvvvvJOWGmq
         z2SQ==
X-Forwarded-Encrypted: i=1; AL+hErHPoSQmMzHLhklNegLsO/hJTfBQRn+v4MoVwY/Qy39ArqzHiYlJxUUJ7XPm2udPqwGukbVioeP4RQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1PPKGK9r9AorRoY79ghvR/dZPOHqR5CzIYdvL5Np+EciyV8/2
	irZJvHtNEatbBn8QvXDNmS4HWQgnwc3+iEURi+5Vf+4SVGg3PyCs2ZrWpQxD6YZR78E=
X-Gm-Gg: AZFdTZe9ezGLujS697AmaLV3EGo6vqx0i5Z8mq5buku3XRxdLYLZ0FGDuWvTUna9C6T
	kQINF1HHOcMJhCos0lbTVP8cAwBnj/M/1RbRviKvWzBpftCKsHeJ+kdSMUJQpdikEMpEMnJT8bR
	DkKFXSrgmOQqTnR/AhNCDglxb2Bc0GFFGPTbU+VAMXZ3SpkA/Aegfcd2VDcbv+ioefAXRomZ+uK
	RXVrRngaoNTW6qZFLRx4WwASTM1gljvCp6x5pq1y1jJmBcSCdvFBNkybYKttI4pc3TdOZ7WqBCi
	e+kXweqqxYvpfL5Hvc5t2GzB+vDEmAF+Ig60/yeejVgO4/rU+HaesPxnX/hAmXgiLqWkHo44OX6
	uzN8rEwNnRrbYZp1Wdy047hOGBRfk8AJOXQU495CS1HMdY2RGYOS1QaQucwAWCPUlJHQlFr6EH/
	4gFMXKoI1WMFBgTOQknlQgbePhxYev+sJtLl/JbCq93cyiNxV7AqVC3mU+OxTgFR8GeFdqWp9ut
	25tXswIGkb4v3MGnBD7gHQCuPCDWdF2pwIFp6tBafVdC7hSNTs0Zy09sblOSMekYIf6fnZWayHI
	f05bT+2NdEOt9KpQr0ZF
X-Received: by 2002:a05:600c:4f82:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bc368ae882mr13187945e9.19.1797071059459;
        Sat, 12 Dec 2026 02:24:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e59sm11136291f8f.15.2026.12.12.02.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:19 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:04 +0300
Subject: [PATCH v2 4/4] crypto: asymmetric_keys - Print the correct offsets
 in PKCS#7 messages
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
Message-Id: <20261212-crypto_trivial_v2-v2-4-5102e0810380@pereq.eu>
References: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
In-Reply-To: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Howells <dhowells@redhat.com>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These messages print the wrong offsets.  The pkcs7_extract_cert()
function prints the address of the parse context minus the address of
the message.  Both messages also print where the element's contents
start, not where the element starts.

Old: PKCS7: Unknown OID: [39] 1.2.3.4
Old: PKCS7: Cert began with tag 04 at 311626400
New: PKCS7: Unknown OID: [37] 1.2.3.4
New: PKCS7: Cert began with tag 04 at 57

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: Subtract hdrlen so the offset is where the element starts, and fix
    the "Unknown OID" message the same way (Sashiko).
---
 crypto/asymmetric_keys/pkcs7_parser.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..69e3b5e796e3 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -232,7 +232,7 @@ int pkcs7_note_OID(void *context, size_t hdrlen,
 		char buffer[50];
 		sprint_oid(value, vlen, buffer, sizeof(buffer));
 		printk("PKCS7: Unknown OID: [%lu] %s\n",
-		       (unsigned long)value - ctx->data, buffer);
+		       (unsigned long)value - hdrlen - ctx->data, buffer);
 	}
 	return 0;
 }
@@ -445,7 +445,7 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
 
 	if (tag != ((ASN1_UNIV << 6) | ASN1_CONS_BIT | ASN1_SEQ)) {
 		pr_debug("Cert began with tag %02x at %lu\n",
-			 tag, (unsigned long)ctx - ctx->data);
+			 tag, (unsigned long)value - hdrlen - ctx->data);
 		return -EBADMSG;
 	}
 

-- 
2.53.0

