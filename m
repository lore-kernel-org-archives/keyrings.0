Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662749;
	b=aUe/JuzlYHO5I4fvGocuFHmmaytVfChlKuiVxRzolY0vfuNuOUd4CmPTVszIITGlb//d
	 mMf7V2dTndwwtnYXlJiKSgYqrcu+SFZVSDLrfzor9Y3tki3Gttj2Wnnh3drv8t3bs53aV
	 zd/HWgmP2wD4zr2Fp0K9eiHwu/pJibRvPCdvN1uWyJfCZssACtTyhSGyncOfcyROeVZD8
	 JWO3GJE5/CV4HC+WbVTwxZXhFHpVzNwBCVgNvkfhmGQaiqkpcO7MQPujrhad+9qaP7Tfh
	 kFsjyru/QvyPPn+hQbizrxCMdVqkRlDpxjz1JiTSZQuxDZ4pYuSblyM5cvwDOIu3lZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
	b=NJjrOx+tNBu2n/Vw6FPM2mEdVCuK198m4nAfyeUz/MxiK0iWw2H8j5yr5wGofOrD91e4
	 eCl15X4b8vLb7I7uCe0fd9HVdgEAl0y0NFO3l1d9c7YgBLBKVp2FlkB3N2u3S54MS/TS1
	 uVIiA9wrfDMKcokn2eVQgxLPTORwd0wtgwNRY4rs5PdjZc+kzoDCzDPc6FVqc6Ho/MX5l
	 FFp/9O2Xmx4WKuKqJVDIRhn5rhYf0B1SVmUskVdG4hmlqM74df9k24ax3xvj9pH+pBzwu
	 v/+249sbkI632bXg7nFH20bUk9t0DzbSNk2hiu45W9NlJIIA/cd8QoIdQmRugpJ39tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sh+LEGbD;
	arc=none smtp.remote-ip=74.125.82.194
Received: from mail-dy1-f194.google.com (mail-dy1-f194.google.com [74.125.82.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB43606A684
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 20:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB43606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sh+LEGbD
Received: by mail-dy1-f194.google.com with SMTP id 5a478bee46e88-38acbc73b74so7237306eec.0
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 12:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798662748; x=1799267548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
        b=Sh+LEGbDE2XKyP94m5Elm7kpj1gTIAKuMe5OEoWG4CGuLTdjECzjH3z6XcWsCO/sO/
         7CxZ6sB74ZrjeYKsODfKt5GSx8iZgxF45100Cg5MAjmww3kBCGBo5Qfpi7/nHKFCIsRR
         oskfLwl2XJTL8qTj64ibfWX2i65mQCnBcOEUFigS8XLPpvabVonE0h4WWRAmRTsEiQ1R
         gO2vPICRLGwd/UI15E4IfJbRv5dp8CG1NKri+NlsemCnQmt5OPPCTqhHpvPy8FdfQ6+M
         VBnZS1riLfZpxPqRVfoXIZxVLeNRM0oKtyxJB6Vtjk95jg/KMDRt4gE3prb3jCZaSsTi
         Cz2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662748; x=1799267548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUbW5UoaKtvVmgsfCHBN8QHrZvz7cyOZUqDun7e+z74=;
        b=nBCFUDDTlV2oFJ6RQE/SLf9R8uDvpym27sRDUJPENK8XNacwHiLIlIsNG3tzNQABsL
         m4s2+Y/nlpnN8vL/ysLn0KzK9Wm+HxvqKapiXsR9H5n3VPlKsIjPP4mtbEtDQ5rYp7vj
         hOP9JPAxCzE5MLQLOaCcWBQZnwTHNi4EFEfi6GAwY/JBvbZZgrKtedDN8AXTCbPxn/Dc
         aH2nLSbDmXFXLMcTPaveg965yvtNK/GUurDsSOIAli2G1d0xbtr8w6l/67aUZnECQvTy
         doSOrAfTSi6rT8nE4FyUktDOcHgeksR98XmWio0Kx+SJl9x5cLGdvJjcfrgM6NoMnNS9
         IK5Q==
X-Forwarded-Encrypted: i=1; AL+hErG7cyf2o9hVOn1NSZvb0MJmy8h2k7rBiyA15O0Jm64BzGnKP8dnyolO/5OjVV33yPjMdPxcS8D4sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSzXwDK7RdU7wqn6E+Hwvd6wBTUSxO8IMqKcTGACMR/WLZaZKH
	8fYj/1Har3kTZnkDqaHdxDNQuS822HIV7xUKjqjFwcWUgs9zeiYwIGfezV5GaDinbSyIQg==
X-Gm-Gg: AZFdTZf5w6YQXVw/6pixS+wbQrzva1jbadL4Ozbl81x24eSNeB1sSWGWHa6PQobr2bU
	syHr23B8QrFixC76kQwR1+XzqXBIM/H1adh04LfQUrRikLdRKbU3JxeDn6zltHk3FFjRICW9acP
	2HGXBqLedfODIeRxgCxLN87EgJQU8mG2LH2gib+wa+KJF1HBDdWbkoG5odpEiW9MEdH3f26i0xP
	0wCtp47YKzJkVXYzBmNanO4P2CfZ5owBR9PIDiobVcv6JUdgDLMaTZ7jc2q/mDD/7b6M44lVI7i
	TTPQGkqBw+fG4mEkCLt6607SKGKp8R6a4R76l5t7Y5QK7GjB+ko5Z6w11nzbyCifMjLTFFiIXi5
	AePs299cRB6TjQNXgi31OrdWL0BRqgu3L5mX7XvewFZdliRiXVc9gA3jHTV0GNs9J0xZxbhrUxV
	0212UOqv0PBYmoeqbyx8f0G9Iy1S5giukUxFB1H7Z1P3Oj08M5niGksgtzC36r6BL34QMW2tTe5
	7JD/yQguxpRHJizzU/3MIhrPtl9dd1GDtAfLpxtbVSdGL3XzBRa1NpBNbvBXZajqUPTMJK+lMj8
	Q7KmjEkSXHT4Mi5+rAc4/kMD3U+Sc9MbNmm5pTtQ0Z2SDD+yEz9mpovTbUba6b90ZLgoud8y3yK
	4Sm46I8fl66YDZkKuwtp1VAEeOOhQfA==
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr29735809eec.7.1798662748003;
        Wed, 30 Dec 2026 12:32:28 -0800 (PST)
Received: from localhost.localdomain (c-24-5-74-208.hsd1.ca.comcast.net. [24.5.74.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm46239847eec.10.2026.12.30.12.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:32:27 -0800 (PST)
From: "R. A. Yin" <ryingp@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	"R. A. Yin" <ryingp@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] pkcs7: Fix out-of-bounds read of indefinite length certificates
Date: Wed, 30 Dec 2026 12:29:21 -0800
Message-ID: <20261230202921.2932-1-ryingp@gmail.com>
X-Mailer: git-send-email 2.46.0.windows.1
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

pkcs7_extract_cert() adds two bytes to the length of a certificate that
uses the indefinite length form, to make room for the end-of-contents
octets.  But asn1_ber_decoder() has already counted them: the length it
passes to the action function comes from asn1_find_indefinite_length()
and runs up to and including the matching end-of-contents octets.

x509_cert_parse() is therefore told that the certificate is two bytes
longer than it is.  If a malformed certificate is the last thing in the
message, the X.509 parser can read past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in asn1_ber_decoder+0x1ac/0x8ed
  Read of size 1 at addr ff110000025793ae by task repro/32
  Call Trace:
   asn1_ber_decoder
   x509_cert_parse
   pkcs7_extract_cert
   asn1_ber_decoder
   pkcs7_parse_message
   verify_pkcs7_signature

The overread is at most two bytes and the message is then rejected with
-EBADMSG.

Drop the adjustment.  Well-formed indefinite length certificates are
still accepted, as the length already covers them.

The bug was found with the CBMC model checker, driven by an AI assistant
(Claude), which also wrote this patch and changelog.  Tested in QEMU with
KASAN on v7.4, with and without the current mainline pkcs7_parser.c: the
report goes away, and signed messages with definite and indefinite length
certificates still verify.

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Cc: stable@vger.kernel.org
Signed-off-by: R. A. Yin <ryingp@gmail.com>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index d15c522d1e83..54983d83f3f3 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -459,14 +459,11 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
 	/* We have to correct for the header so that the X.509 parser can start
 	 * from the beginning.  Note that since X.509 stipulates DER, there
 	 * probably shouldn't be an EOC trailer - but it is in PKCS#7 (which
-	 * stipulates BER).
+	 * stipulates BER).  If there is one, vlen already includes it.
 	 */
 	value -= hdrlen;
 	vlen += hdrlen;
 
-	if (((u8*)value)[1] == 0x80)
-		vlen += 2; /* Indefinite length - there should be an EOC */
-
 	x509 = x509_cert_parse(value, vlen);
 	if (IS_ERR(x509))
 		return PTR_ERR(x509);
