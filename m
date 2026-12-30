Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660087;
	b=Ft4+12++oR5tmta7VbnE17xYkWupQlxxNetFzT5pFISuaggbQw+5o2dzOCB5h5wvARJp
	 iedGj6U6ed6VgS4yZ44hNCrskbdQ+CvMNDDXPLtraXZ7Qaj/UZAqesF2yMD3aC3BLkSMh
	 EII/UhkBTtDO6acZFoKEKWk6ELZGmAJ+rX6ta0qrNgPDf+zCVyXhEj67l04uGJpdi1Gbh
	 OCSpBClv5SPB33i7nD4UHtxYfhzXnj8fTGpE79DvPk3qRUtSE1EKFAluHz+WPWGMYgGJ3
	 dFBNLaB0FFpe9OCKgLwq7QVtrtSO3wDPVm4jc9hR2atNHGJ8H/mLmU3gSbRzttpDB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3nvcGBa3Hei4vCxqLNKWPysgnlno+y6TL8EPgZVkrk=;
	b=DP3UOxu+JKs7TUoqAuBaD8cqZ2buXWaCVw4B/f/pQRisojwP+z/ikWrrYeBD/CtpmT/E
	 rHICrgxSUM27ZbObpozCH7J5aOJZGVb38BEWfVTu2lD5OfhXTR8EYTypGullsPata+9y3
	 ZwfSD5bnWYRwWdVpXd1hOEWSMjwgIvXt6d5IrwK2BtSBrxvaUVrJgSQ9oaBISo1cl/ROh
	 d5DxBGoHhPvZAo/ccrtqfuN7apqGGehmqOR/0Dafi5BDYhb9fcUBaGwNWO33G7gPvQl/L
	 EPGcOOndh+3jXLyrrWvoF7s2FUJ4GWMYKu+yqRwYfIBm9ki3TLkJocUrk1VkOfxpe8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nU77djOx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B45606A690
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 19:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B45606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nU77djOx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2713781f8f.2
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 11:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660085; x=1799264885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3nvcGBa3Hei4vCxqLNKWPysgnlno+y6TL8EPgZVkrk=;
        b=nU77djOxdjJLUiDvC1GQ1zIDxgRya5ltKswztrYImisWhMwXPmq4R0FNiNrwMGiNu7
         nfdHIyICvVYlbVg0PMC6pJ//580ieJKYK12Gd7hFCuPU2Tn979cqzIxclSAyO7yDO7fm
         47iA+BAhOOdgOlsMXxZZdQ5fF47xUvryuVxrHBejbcN0J+JfzXRffIekWwdg6fKlE5xX
         ijBjDR5RwE02k8yVoAjD569DawUk4e91bl4mPzlWQTa6stBqmA3appHVXA4iGWdoBiYC
         YjRHmsfcuLcsaieI7uSL0NiAH23JZZkvrqbFPSDhsvE81B7m5lVrSgCK/fAsx9H3ZCkb
         bBcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660085; x=1799264885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3nvcGBa3Hei4vCxqLNKWPysgnlno+y6TL8EPgZVkrk=;
        b=0ZJ+d3hbeofijVtR8iwJu6HePF3Cx9d5qfOO5DcrlAj+D5Se0oGPX0OJL/JbaMK6zD
         gNggOo+SVGuE014UZAN99jd3rioq7HIm2MyZZHqwjvEyHnKVYEcV96WPIb5l+2kRrMHj
         2W9FzWOfWa1+a1z1Gpq4l5C8+s4YDgqfFDMmA7/uvmkBmIi/hbc00Sy1hkn9carmg+ye
         vOCvjfxpLVpON6Bs6ulWPKnpMGCgmoeW+pN9n0AV2Ko9SAx3I9ZbdYnJNxHRwKjgFO9N
         YV0mCJeNxNs9aaEGTSEZtifi0mc9//KXT9L6Sj8c1mBL7j9OKPuq52eW6dnTMJVjqFDv
         RBEQ==
X-Forwarded-Encrypted: i=1; AL+hErFx9nXvQAfq1wlkw4jv3V4LNrOB8ESZgyzrytVTJqgWJhVTltPAgVA+mqI5+p04JtXEidfY+P6OSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEX4gW/FVbFJEygC5e8EISps9nYLANWFDMoG76AUzhQMWAOjLK
	X20WnnMFuCTvjHzlBCmY4Bho+YBw3BQZP0UuNdXolyG1m4E43Vnf6IF1
X-Gm-Gg: AZFdTZc5amigYv8IkkQr1RzPiTM1m74BMebz+wqI6P4XPNYMAq1MD2k2F2LtwTtyGZg
	Q4g4aMcDRZUwNxZiNECi9GgBQ9iQ/c6Lt2KIQEi/JcwIh6jSfv+SlfZCeZeXnu4+7of9HaapzgL
	QeBqNmX2q+tD6wPV58F9DvCaWagb5+7ZtEOTaPA3Lo5yBGkj9W73G9ILNWwE+sDDfxrAoSbvYfI
	GAAKWrFgUNFBUAH2hrVzYCKIzy5lcrLCjvmjgJ2z+w5Nmg9/qqgVOR1/2aCiwm99r9yEnnQJq0s
	nlFY/HIux9LZBkqXZ0efzEKafmYh99d9KSf3te9hZVTKspVvjAL0B808JzIfPlgqJ65lJN4F/DP
	73a907t+UkrAIURQE+QKAuM6KV3pexYPJspErYozJrpBisu74JLHRsr1vRiJdkNdznVybLIltah
	27+yrDmSm8P8GCiv2nT1r6C/bD2AmNniCGEbZD72gvmuP3NcCmgHjCha52bF7ulCsunr9NTjdpJ
	QVtWz6vVe+FoxKiz/0/zVT0Jwi4YAK/8qOxya1UMuGLqHdg4irdNfkfDWx6d+iqd4mDTRNL0kiK
	orPHTMwXDDNkZ299vxGRpiaS2STNrmxFez8grfO+xb+xob465EBwwo1SbTPJtqXAtPdp/Jyqed+
	OChJ2qGfAtZR6KlbeLnykeSheBXsOupUW0USizCfZqJ8l
X-Received: by 2002:a05:6000:471c:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4f00e0e021bmr50047787f8f.35.1798660084803;
        Wed, 30 Dec 2026 11:48:04 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:48:04 -0800 (PST)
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
Subject: [PATCH v3 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Wed, 30 Dec 2026 20:47:43 +0100
Message-ID: <20261230194743.427843-3-titouan.ameline@gmail.com>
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

The id_resolver key type has exactly the same shape as dns_resolver. No
vet_description() and no ->request_key(), so an unprivileged task can
create an id_resolver key with a description it chooses, and the kernel
runs /sbin/request-key for it.

This patch is more defense in depth of the same kind of patterns !

Did the same as first patch about publish cache credentials before 
registering the key type so the new vet_description cant observe a 
NULL cache during module load

Fixes: 955a857e0626 ("NFS: new idmapper")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
---
 fs/nfs/nfs4idmap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..48507091ef13 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -183,8 +183,16 @@ static int nfs_map_numeric_to_string(__u32 id, char *buf, size_t buflen)
 	return snprintf(buf, buflen, "%u", id);
 }
 
+static int id_resolver_vet_description(const char *description)
+{
+	if (current_cred() != id_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 static struct key_type key_type_id_resolver = {
 	.name		= "id_resolver",
+	.vet_description = id_resolver_vet_description,
 	.preparse	= user_preparse,
 	.free_preparse	= user_free_preparse,
 	.instantiate	= generic_key_instantiate,
@@ -217,6 +225,11 @@ int nfs_idmap_init(void)
 		goto failed_put_cred;
 	}
 
+	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
+	cred->thread_keyring = keyring;
+	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
+	id_resolver_cache = cred;
+
 	ret = register_key_type(&key_type_id_resolver);
 	if (ret < 0)
 		goto failed_put_key;
@@ -225,15 +238,12 @@ int nfs_idmap_init(void)
 	if (ret < 0)
 		goto failed_reg_legacy;
 
-	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
-	cred->thread_keyring = keyring;
-	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
-	id_resolver_cache = cred;
 	return 0;
 
 failed_reg_legacy:
 	unregister_key_type(&key_type_id_resolver);
 failed_put_key:
+	id_resolver_cache = NULL;
 	key_put(keyring);
 failed_put_cred:
 	put_cred(cred);
-- 
2.51.2

