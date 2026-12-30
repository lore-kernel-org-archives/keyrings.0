Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660083;
	b=UcS/hiLFRHMo1YuJldqUbM4qyH5sMVHOwvDJNpD1rN5U85/Omg6pR81G0kS9LT7bkKt+
	 4sSUHEHzOtPmTCDp9hPQrcnUUWIsJrFh+xr0culorqi/3OxLKMAkLM5b/1HkM8/AFDik0
	 QU9w0gw2e+Io550hF8VXicL0gcmYC9mgvJ/vSyzAFynSBzCvz4Uq74kxbgJsMA7/gLdlb
	 YoCPgPaghwH8orWGUJ0HDR81zlc+NMrcym+u7/aXI4UVbDvlI7KxqYSpK97ND0oQ6NKsn
	 3AZanD/LJQAdr6U9MNynao9QaTAk0RyNIFvCPDvJLqjkGPfNddsfl2RoIvcxcZcn7rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3SSqs1aka/m9J4uuxLf0Fg+x8DVNFtrsm2oIEv/dDO8=;
	b=QhYA+ZY9z540DwIK6ln0sok2rR9eNAzoLBajLdxupTqFeDcy63wTuyqfXZiyHsGjiee8
	 3Z+Eyj0/0LyFeNigvpqba3mHsZfwU/Imvsg5mE97Opk1TjZl+h8h3Ogn1+Rrsm015fUqR
	 Jh0kvgNaFQje5bM0l1WNIoPrTzhXTzFh3qOXplnP1wmudN2D99iQUXajtZDgH0Dif1Kix
	 /ZKaiVd7Rm1/AoMCEo6NBVn+05dD+Ar0KgVVLgYgxUR5LSHoCkelHGgdpPxE6EksQSKjy
	 Tb4udU5yC6uBj6Ek4lSK4kQRElzxAoJBLVaGtEgT/ePt4Xk/TTETCS8f4R4Vo9Ne2LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QS//xtVv";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AD4606A68B
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 19:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AD4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QS//xtVv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3194990f8f.0
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 11:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660081; x=1799264881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SSqs1aka/m9J4uuxLf0Fg+x8DVNFtrsm2oIEv/dDO8=;
        b=QS//xtVvvMiuEzyOP1fit7l3nBchmZOcch1xUMcZZ4z6OWF7A37hwNV11y9C72hlxk
         /pEeF5+OG2LycZ3md2uWgrk6WD9+CZ+FcGpWHiUHQD1d66BQVJnFJB6V8cXFV6ykUsEA
         FHA7TESZJuRRw2cfGZ7/Vlk/9dxcs6EhEs36TUwrYHMy1F3wYWfJH62wm4Bl38KSu8iR
         dVm9HloEojhu/5Fo7VNDOWIkYYCjknlqkLAYD2F1YYFmgxh3zN/ObhL/woo6ngccsIcK
         zcMIFNPVJ4GV67MkLZYTzIbF8trrifCgGqo+ePH1hThsfQqD1FHypmltVh8SdqXFvVQn
         ONqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660081; x=1799264881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3SSqs1aka/m9J4uuxLf0Fg+x8DVNFtrsm2oIEv/dDO8=;
        b=hfbyQevGRjetTaxowIFmHZUQGt/uf7ErIklCASbHmQj81vURGJbFGhPQK72DgLfzlD
         fFA4/FTZCWsm2/sRbRDUF1DTuWa04FdhigzUnvxMSFsTWmGqIrCbScGXYG1lanQLv7R/
         EE5nepRqbtIBV5EcZkoo5Nci0LLTPU1AKkb3UYMBCXgg07HYbefaInJdcUhvKK85QqoO
         lfPQntafI+VdD2SqnPDgPocYuQ6o3lZ+7xdM7E90GAoooI6b5HfiHYifSFFtxsLwH7xG
         eEfX1nQEK6qGXsb4pfyY2X/P6AiIfpfQhiQNhPgQ/CItCX+1eH9+zdHWTt6q8pDEtol8
         0MQw==
X-Forwarded-Encrypted: i=1; AL+hErFDGRvDuw0ft/jMO+CCDvxvlrpL5VXmfkJFs6Pzs9Wy4zF+38+ryGzR08aS1uki2RiEbnub9uEdmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIwxsY6LIR+6xpNfD8/DAPuXSv82VG2B3sFPB99gcoPIiouYhH
	cqCe8oalnts7NYqUJqayBbOTcoy/kZBPaj6nNUFLCo4x5aBZJXdvoyH+
X-Gm-Gg: AZFdTZfMKasLJTiee+jVKKNchuw3FdPdLXwGo7EkYzYerE3cbJCaAVuHmdsDT+9ngPU
	epT40jcNK35uvdpD+O5Kt9wgyqjl6LrzaoCVsUAYbKVutriSjZkhrdBK7wrFZE+/RTo//2CudMp
	9ZUwu0Bp+YppsKwFneQCZVCbFgLJlfIW1mVvFxgbVMpaiK1XFxggoT+SHwN+04/EHDlcGnEYIh3
	yTCn+ZlKsWn4/9Q/ziV0J72Jw5hNRbYUBtL8kVWRVr09Un61kHfZQmTZkoW2k7u94BkwIvecdle
	vcRrQJP1jbukKf2nnzBx/QABuNKAdV6OslTff+wVi+wwAK56Mz8zpphfNJZWPmv7ofYxWXwE4Oy
	HtN9KxWG06iru1J8tK1KOQ/u6QP7MSLnw+SxFiO40+td1TsMYr8gHd/eTtwGo2A4i/qOqzXoCM0
	IbkJ/Fz4b61B3eweBrMlAz4P2OUscyvS6jrr8YZ3OlEUV+ve9eqE8WfS79s+QzhebMi89Bob4cN
	QHQiD5kMb0GHMeGj5rR+93IY8TndobLFq+Dy6HImYkwDkEfyiM2o8fu5VDm23i/0LkMkaWlEnQ+
	xpsYikpMmj1wcZzN/lSAVskb0r6Tw0Jb/ICgcu8DEhHSpS3fnYguBSf08xVzwBqc0+9Q1wrUQ3K
	AnDzVUs/ciReRNDa9EGt54N27LnI8cHU4mFr4VmhQON9a
X-Received: by 2002:a05:6000:24c6:b0:4f1:532c:4823 with SMTP id ffacd0b85a97d-4f1532c4b4amr30872021f8f.11.1798660081234;
        Wed, 30 Dec 2026 11:48:01 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:47:59 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: netdev@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	keyrings@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Wang Lei <wang840925@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Steve French <stfrench@microsoft.com>,
	Thorsten Blum <blum@kernel.org>,
	BINAND Nicolas <nibi8z@proton.me>,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
Subject: [PATCH v3 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Wed, 30 Dec 2026 20:47:42 +0100
Message-ID: <20261230194743.427843-2-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261230194743.427843-1-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
 <20261230194743.427843-1-titouan.ameline@gmail.com>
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

If you do a unprivileged process with a network namespace like with
unshare and then do

request_key(2) "dns_resolver", example.com

The DNS query will leave the namespace boundary with init_net which is
the initial network namespace and will resolver will be reachable.

It is because the problem is into request_key, there is a call to
key_alloc() that register the key with no ->vet_description()  and then
key_alloc call construct_key() that also let ->request_key be null so it
will let a unprivileged task create a key with the hostname it chooses and
the kernel then runs /sbin/request-key for resolving it which is a helper
and this helper is launched with a kernel worker tead which have the
initial network namespace. And so it takes the real dns done on its behalf
in init_net and read the result with keyctl.

The fix is for me adding .vet_description to key_type_dns_resolver, so
only  kernel own dns_resolver_cache credentials can create a key.

I also think that we should publish cache credentials before registering
the key type so the new vet_description cant observe a NULL cache
during module load. 

Fixes: 1a4240f4764a ("DNS: Separate out CIFS DNS Resolver code")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
---
 net/dns_resolver/dns_key.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
index c12bf47d6363..10a4a8dfa229 100644
--- a/net/dns_resolver/dns_key.c
+++ b/net/dns_resolver/dns_key.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/kernel.h>
+#include <linux/cred.h>
 #include <linux/keyctl.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
@@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
 
 #define	DNS_ERRORNO_OPTION	"dnserror"
 
+static int dns_resolver_vet_description(const char *description)
+{
+	if (current_cred() != dns_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 /*
  * Preparse instantiation data for a dns_resolver key.
  *
@@ -309,6 +317,7 @@ static long dns_resolver_read(const struct key *key,
 struct key_type key_type_dns_resolver = {
 	.name		= "dns_resolver",
 	.flags		= KEY_TYPE_NET_DOMAIN | KEY_TYPE_INSTANT_REAP,
+	.vet_description = dns_resolver_vet_description,
 	.preparse	= dns_resolver_preparse,
 	.free_preparse	= dns_resolver_free_preparse,
 	.instantiate	= generic_key_instantiate,
@@ -345,10 +354,6 @@ static int __init init_dns_resolver(void)
 		goto failed_put_cred;
 	}
 
-	ret = register_key_type(&key_type_dns_resolver);
-	if (ret < 0)
-		goto failed_put_key;
-
 	/* instruct request_key() to use this special keyring as a cache for
 	 * the results it looks up */
 	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
@@ -356,10 +361,15 @@ static int __init init_dns_resolver(void)
 	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
 	dns_resolver_cache = cred;
 
+	ret = register_key_type(&key_type_dns_resolver);
+	if (ret < 0)
+		goto failed_put_key;
+
 	kdebug("DNS resolver keyring: %d\n", key_serial(keyring));
 	return 0;
 
 failed_put_key:
+	dns_resolver_cache = NULL;
 	key_put(keyring);
 failed_put_cred:
 	put_cred(cred);
-- 
2.51.2

