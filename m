Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373476;
	b=KtLFeCKwx/QYj5IP4LPhLs4R04c9YIPB+WsvDbm7JdMmdqbzmtwl459DHgqYokKlIWmZ
	 y1v98r6qXzESY9UHfD05oVbotUpt/15yCjWzB8c9n0d3Df6jauBphSwQ77n0BEtmYFODo
	 OcmAj5qJHRdXiBiFWAfCxAnFBQcbjOt+kdWKezALTcVKsuHdWLJwejOZra076LFfX8c6e
	 KUNMEMKojZrK6/uJ4MyYiq2+DApUShnC86uTr5TqxuRpRbJG1de01XpqAdrfgIm2C7xd7
	 A87PLxEGNM+lOebiShYXQBB2mf6Gz+Vbi4mZAo/QEKJ5V9Seim8DE71osNyrIn7V3JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
	b=1QbXzYZRbBU5j/x19nb+Nj6aJ4qLspacs+83nlCQs9JrmG0EBnXDToNPtLMs6Ewft/Tl
	 jTK5j0BTdK1fDxu69lCOFqUDamndrfsYHBXiqgIv8yicNWotIKvOmyVoGU3h2oM8kNS4h
	 lGzNKQc64kYG9sPJyj96ev5JpS8dnptICOT+XWnL93BnSKEOwXglQgDGpBgJo0gEhYQVb
	 PA6hFf09/ZwJp23E79HxVpeAdnmdh2XCgnQgR3n7FNOfPzktnIHoo6bMYd816CgNbyo8x
	 nMBgkbQul6viKassczo6TDc60XVrUtmyXCAFP+pBMZIFYwwNRt+IsPxPiLT63mVS5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CnGZwSgo;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3590606A336
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 08:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3590606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CnGZwSgo
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so3209105e9.0
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 00:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373472; x=1796978272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=CnGZwSgoAT/K+/X3OeGGuGRXTJNtvtw0USQa1LydEm6v4JoIgBLJGYz7hQbmlB+LX9
         RIU8WAtwzR67WjHBwm2hgk5309ie3vm1kcg/1q4FswKwWipa94bStZpb48sVtntvF1mI
         qFrkmaX99SLUDqlFeEvY4KSUswQkWsLtfkonGHl2A0Gw2ajqiUyDvLM0lxNfjTGakiJ6
         cIyDgxs3scGKfnKZCICB/rnogKFvd3zRLl+y373uNhMZoDUuwWYERdJ7eXwYWrPfgTzY
         5CoZ2swRzgPBnOyoYXjGIOmd91BI+c2Ey2TJrZTWbb2os63Hil3ngcB7+n2Iv8Ig4Xxl
         2rpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373472; x=1796978272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=O/UZpxCQibgVlcxTtbUqKTVe7WlsCXHDWmNMwxRQBVB8ZJQihhTpAv82IJ3TvtS1nK
         RhudaqQJrMvbpO3wmbRYdZuBGIfF2xJ96b8gas0XgCmd9YUxgBZTnR0csnZaLRc4aDQv
         ahVwTOO5BpEzQvqAmFnyhYBRSu8tdefyEj42P3dujxrzJIZMi5UruppwXQZS6vpK7bEP
         pAkcG/9HqJ7cLuH9Ml61mymk+WAxGZNye2B/QLWN62H+0Aye3fVUkdqfmoixN9tZToW7
         rSMrahbc4gztRphUaN0N0Ury+jAcrqWAHngn6+tzwRTFW3TSOBrMXqgNLvz3XhbM7fi8
         XvpA==
X-Forwarded-Encrypted: i=1; AL+hErGqZRggXK51laPq72Yz0/TWvl5Tme+brOxyzHqBgfyFxGHwlaZcj0vswo1WkRqKwBwCKQCjTWAlFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9M5UuhcYSkK4x5qerpQ4jCROEYIYl8I1RewRlGhcAjzDRyehOr
	h6cO4ADADquW/Thdm4W1zd0jFH5HCeSgnnYLjbJvRE5eV5wHBvYNhtFo0+S89CGmcIU=
X-Gm-Gg: AZFdTZfZCoXMqCZLhsWintuOcD8mDjnUxsA4Jx6ZRi9RCKA/a9wo4QfZee9T4F3p+/L
	CDWznNQH+jSZxe3iUf0Q6+Gi5aG5tcy0+QnCufTdYB06GVWOJvFF0ZZ/cEh/VqkZXzM7a7bkNZp
	dOeh/SANYqJL1onma4L4jZubtGDRjD0vARpBtZEtOG/no6nhZ7HFCUaUPtAIyJI5IhhsCX1LuQl
	7lIoFKPb/09IEnm+Q4ND9nc0hUa8zCOp/GFB6D93VXw9K4PJb1qyrfYo4nga3x384+GNdr0+IQs
	hqW8VkqCYTf36ZifqpFQJwp8/QhlXprrbbyo/OWfcg2uOtmUHCzUolSKECKGIKttnPyJ/Nlk7QP
	brW+uEijj5HYEWjUTOjkftLkgrOMfUuyTELOYk5b+5pEbK7S0yx9HgDaTpVLA2oVRLzRP4E5O+M
	/VSNSbLiu55gvvrv7WQ2NtOgoBvflsuNjbumnql+5QmWM2+8yvYTPy1J0wVGoiBXYaXHq5qLJG2
	O2wdANY69zzWAFvNP2fd9Y4i76H0T4Xnho5HE9KQUhWA0KriVdgGByvVTcTJY3BSomxVJrJNk7H
	dEOd9kpNF6snQv0h0Oso
X-Received: by 2002:a05:600c:628b:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bbeb8d6bbemr21957135e9.22.1796373472031;
        Fri, 04 Dec 2026 00:37:52 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm39835845e9.2.2026.12.04.00.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:51 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:38 +0300
Subject: [PATCH 2/4] crypto: ccm - Fix off-by-one in set_msg_len()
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
Message-Id: <20261204-crypto_trivial-v1-2-9e0865f6d9ff@pereq.eu>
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

RFC 3610 specifies the message length in section 2.1. (Inputs) as:

   3.  The message m, consisting of a string of l(m) octets where 0 <=
       l(m) < 2^(8L).  The length restriction ensures that l(m) can be
       encoded in a field of L octets.

So this limit check should be >= instead of >.

Nothing is really affected by this except everyone will refuse to
decrypt your data.  Also you have to be a privileged user to hit this
bug.

Fixes: 4a49b499dfa0 ("[CRYPTO] ccm: Added CCM mode")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/ccm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/ccm.c b/crypto/ccm.c
index 916441e4f2b8..b7ed78b7a168 100644
--- a/crypto/ccm.c
+++ b/crypto/ccm.c
@@ -72,7 +72,7 @@ static int set_msg_len(u8 *block, unsigned int msglen, int csize)
 
 	if (csize >= 4)
 		csize = 4;
-	else if (msglen > (1 << (8 * csize)))
+	else if (msglen >= (1 << (8 * csize)))
 		return -EOVERFLOW;
 
 	data = cpu_to_be32(msglen);

-- 
2.53.0

