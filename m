Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071056;
	b=GhBhiCdTlLPLJeskWm7c0orM33crfY3KPKGjb0Atr4L2au2zx2ZvdFZJDbQwdFd9VpuM
	 WxLutbsDveIJ/woWBm7RKjgoKDc+VJv4ZmgTOcStb0avhXRjUGPaoJsW0l9rCyDEc7rAD
	 2RUgMSEzZbPlX+bYiu8Mn9ak8Qd2x5ShiVM1Udt8ChFattHmV7gjK2VkZ4TxDL33ygg5F
	 cBFPYvV7MEdwK9VkLklMr9ORT9Q1f9hT//cD+55GM7WAd8OtiY/Zw8xJiu7Mm314kcaoy
	 FfSiXmAlRWoeTWYYWcmRz6I09lCzSWdd69SKlg9z7+/7BVuhmCOlIfRq9TQasmPnN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
	b=bv1ahAmrKVTgxR0dKZedNGFjTLJ4QNJ1sgXGG5jI+yXJqdJ+V6Qf9E3JX893g36KR0X4
	 Xr+Lk7tE0u3wdtGoyydieCpomEdG1KncKQdgJMlP24gIrP1k+hLBrZnolOuQT6EgBYEw7
	 Aqq+4DnFscgO3y2pAg1LVZtJJijMgxzYimM4MIhnvDNvdQe1c5LqIXhDerDmnEn8IJog/
	 dpkN/N7DzlLy/ttTRUkjVn6UBwndK1jCU9J52y4b/8tZwYNwI37Tdeo6KgP35r3cNUYDZ
	 4Xx0BpHxX0BeYEfA89tNBpmJZVNgRr19W5MO+U24uDWrUEIPlBt7ST3+c7aKl/Q97VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=W4EX1vg7;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D528606A327
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 10:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D528606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=W4EX1vg7
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1067466f8f.1
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 02:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071053; x=1797675853; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=W4EX1vg78zYPEiiRfZB6QTzfWo6kQNqpDEXOw2lqmTfcT9T5IksB6dj0vjZ0U3hCws
         /2m/CopX/juKG+kqWZJdeFHXBI1YueVQClPJTU1fO57O7lkB++qzJJ/9nRNYWGDgYft6
         ZUzGmtz4oX40fyM/V+RJZHPSfliz7SMJPASdS088v8CyilgJ8zGYta65EUhIpP26vpGr
         j3rHhtofULhPH3PUPo3hWwAN1rZBYJZMorKq91rbfcwTAHpr5FfnDv0snxv4xS2oPWH7
         yFbbJqTybwp32efetVur6H77+UipPdXhDq2KjmrD81ugAK1byy3bTnAWkRIubdhviReE
         iKuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071053; x=1797675853;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=tdNfeeqA+IYtIcTHNbctn6gEfU20i7Nsu0pVDB6SgS67JskM98qagoS9JGkoqSCJJI
         Z7UJddGJ8pfIyCkjfX//y6EtdiRjpdBgPNmNl9n3+dodai7JN/PzzWEsioXBuA41eswc
         kYPwEzIXBBVzoYtKAXnCpKRRM92ub/iXyjnBbhsXq17ERiCeOaNsg6alycpNc9Vv7Ctz
         fQctrnOTq3RxsHswzr6of+PkYxZPjUlGQN3GpKWhM2q1zsuIMPjCvXszETUximuSXTWX
         KbGpRQyekT3lFPvJfyp7wZESR4D6hdUu71oejyvZEOSN4w9kyedGNVX4eYEn+N0N2JdM
         15vg==
X-Forwarded-Encrypted: i=1; AL+hErEyusgHm69u1EPUEXjqrnf9WdRr/+ELAoQ4cLFENZcy/zRs7kCeLz/KbuSMEEd+G/5LMZkLrIYjzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SlyuOG5hPUN8FF0CGrRAew+abj4POHDeYN9Bv26J8E/5lVTsB
	qu8gU7k+OwQfeDWaqG/dKkY1CjNqqk/z6j1dwuHsNKQ98LAfuTVgvYGbyWtF25P/zy0=
X-Gm-Gg: AZFdTZfuQkhY3CyxswA9DZoP9hKlLqtzDuVBTBRWhyiD1eGFfFhUsEsSbrDlFhORmcQ
	r3HInxViGtuvLxa6CvHsJVKNI0qRcs0Fc0cSi52C8JgoOEw9UWgJqBia3qlEVQ/2XDbgbgmcGNx
	PSWUIktswz22Gm3TKsk+rLc8CoaJWUfavMZFZI+Y7TPZLwZ4Ho8p+4jgZ8o7kk0s08mfGza5bGh
	MXWfNnwZGWgF1qD+sBz1BatEGIQ5ZMjyX0M/1m0A3Q5HQ3GzSlh8HpHfAmD/U355SXQf+B4/Vzc
	qzMho/fi4z0GRGSYLYtAb4/mv6rl6byCCQOkFMFjhQcJbiSe5eo9TAQ+lcxTfqM/TenjcD6wJqw
	uv8ylAPi2Tg3DP5s3KrC4297g4+5SiTC4/bQcumXrZmwc0blDBP5IRTsDYuX74tCkNzru3FO8lb
	gdhp+su9XXfKtYPO3DESjmKAcckixpp6IiQnqZBT2XrnrZiqzQqSDwpUtHhz1VzdPY1sYZoyoA3
	5KMiko2Z8h8Mb6LW0pYMet+MuVvqgwCOTyOh/NBKrWiXn7DGsY0h3t/asrU5OF2Q6h+tjXEvzVi
	C9J4DDV3qjtQS7txJbsO
X-Received: by 2002:a05:600c:3b0e:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bc34d44daemr22516255e9.6.1797071053347;
        Sat, 12 Dec 2026 02:24:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm87299925e9.4.2026.12.12.02.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:12 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:02 +0300
Subject: [PATCH v2 2/4] crypto: ccm - Fix off-by-one in set_msg_len()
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
Message-Id: <20261212-crypto_trivial_v2-v2-2-5102e0810380@pereq.eu>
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

