Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636763;
	b=s3a93yZWf+cRfJWSy3wgRUpShbrXe6g7XdFnJTz0m3IsDE2Y+AF0ktmXMLMJZHN4BXq8
	 aLt10JtxBR+yI1gLY6tZxu1Ov4bjYwpy6XHnShYNqg+Hwci+lpN14h6FTaqCZNO2N220p
	 rXPhE6JN8jR/Dxp/0aseNYnhxqgLcuV4z0yhU2CKdBsOak5aYwjBNxxrPXPPXz1BUVB39
	 qXUcIVhhpkI4HzfDdFSexkLW+AFgE3vxj28FhG+A4e+V4HYBW7zQtzVq7NWWPOWKgh5rG
	 9gT1fD1yJnJiI6ZGbaLSQWosAtUPGtRWUuctDy7cOlyvKUYcLOLUy9vUb1R4IN6TdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
	b=ZVXCxyXzrw8BXXWQGbQa0RIx2aC9uheZQfgKl3B3D8kovbPOAwzUpLwiCjLlrqxBntLL
	 FmSpQY8OPpCXFhZtK9M+aI1BYvRJX4O5m1/bIx/Cu9fHdK6pABFp79urxD0mSjuDamj/E
	 8/cQCw84uQ2Jsz+VEEgS6w1H/RtFOdIRxb4Uic/dXJvMjjOLBsy58vSUyUpD61MoE0Qil
	 B8ExvcyCO+hKSxxL9UZPy4C7yOGAvi0oIZwvjjPYCUlPc8AQPHT06bkEzII65zSgj+WaO
	 OhFtshDSJmPveA18meBOMI1PYHuifvSPGsoWGUjTY4oJ5fd4+XZ+98/KIc9qIxNr14Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5C3606A31F
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 13:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7656669f6so41959565ad.3
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 05:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636762; x=1799241562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=Hyd6i+9WP3eE2aLnvproP/NHR1S3cV2YAGAE2veNckfChnjoc+cEnyh5c5naA34Gtp
         jSuKh821F/pu+BdCvC3Bb0htiTJEBwFasJki/DfDNvQz+8j1GAcO9jtvhwZFhDTxQfjT
         VNSdSUlVnVcj0Xd89l2b4DpO6VmGBq49egeDInKq6n909SR34r3Y6pe7wYC821nIHrdK
         MEATS9Ihs8sjtx0/ogHNVXpQZRcwgs7bpd64724EhV5XKJYURk+81J1g18NwGgpL0HkD
         CokYcZgQ1HVqkZjAhoFfoo6r76VP9tkc0tkNNYCD0b5HXKoIAoqGU3X1aP9FslT7Pt5Q
         C5Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636762; x=1799241562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=NW0MidF7DTaQcjMPukgbVrUrj8NkTiWB6Hp9IBY7GbkgOFhDoY+RZQ6VPCW7y5my7T
         xpUPjoTuJuq2y8Uo1kvJRK91TRGPubAW7ZFiq+wUyX8bn9P+HO623XB260IKisZErm21
         HCdTh76mprLsA8ON4lWE2IYd/aXpPMMN0Z1CUg5oDtJkswP6x05rR+og3RZbrEIuWq/E
         Pz1uw/LHZhXDKs7aM3U7UWkPie9ID3Hm0yTc9mK1iqu8uyV/DQpxzY6p8QnLZ46h0+So
         qj1NrUK2TtC8zDXpetDyxetJz18pA7VbBnPTtdpdXnHon1LrBFkiFcEoep9GgefGl9ZA
         9p6A==
X-Forwarded-Encrypted: i=1; AL+hErFT14STs+MgOlTN8IGVMvDcWKUytyZSjuzF7HZze52wyiqzwsWXB9zeHb6Ixb6p1ekZm0uVxS9Jjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEF0gbODCFV0ANb2qKABoJbJ1DZ2+VEMtSGAIhPXCGMHA2fr5L
	KaADXPFHzf43UzjYFLqPIkfhY2A5hSH6yKMFk1ELP86gam88wp+i/Mub
X-Gm-Gg: AZFdTZfEfs00RDemj0PuhyoQYeoNw+OTOB4LbZVCG/0Vb32NvDyed62vjpkU8eN2AbC
	nihDNiJL2RQn2OzF1WpKQ77VecnOWTF7HkPmydMhvzsmeTkB1k3Alo20z/ddn81E574NpM20OQy
	gELwMQ+Z4PI1toqMSyAOFKT1GQHNkaRAIlY3+59AUNzN6LG+fXrK4xfqPyckAe3+lhbul6KWb9u
	U2hjjp8MflOuX3KEnQuB9ge8LTIPCfOpDl/WPmUk9Uo0WISd4aVcb5yeSqAyOAAEmMBUCwGtvsI
	zgXeUs7kDsafOA/RgmCTVbfZIXI6mIpakWa6qdECtYNvk02/RuiyRRmSbbEDgPFmW/o9tz6v6wl
	ZY4ckoLdmbHKTTCPlRuBsf78oSXTA/YlFrIgZ/BWeM4CRNBvQwuo6845HN6vDiVUHKr4KtNEJGq
	j9RagTklfyjW13NxITm7dO266MZvCGNaRYVm6o1DdZnzgJdcIUKBf5eG9lsxVXl+i1fJM4ghUua
	RK6bn/whp8RKJR/TXuuwjWfXo5UiyMlkuDrw0TlSbyc1VEGXnuhv9RpzA9cqEO2hOAmdMv75krv
	NFuGJUKzRHjInFn05sylX4O5Kg8aASqEetoIncg3KtzwsbikuHKSYQxho986d3Dqs0DzRJBc270
	UB6hMdHBWMaeCi2s7d4TemUshbkMtCFORMU8QbQzJUqy6CIhN4OiSNHmYWbRrBRlc+xkU2Eo6Kw
	Nfy1k=
X-Received: by 2002:a17:902:f651:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f772110aa4mr206317255ad.10.1798636762257;
        Wed, 30 Dec 2026 05:19:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:21 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] KEYS: limit the total search work while listing /proc/keys
Date: Wed, 30 Dec 2026 20:17:43 +0700
Message-ID: <20261230131743.1916-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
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

For each key that its possessor may view, proc_keys_show() searches the
keyrings of the reader to find out whether the reader possesses the key.
This happens with key_serial_lock held. Keys that the reader may not view
produce no output, so the lock can be held over any number of them.

The limit on a single search does not help much here, because it applies
to each key separately. With 130 such keys and a large tree of nested
keyrings, reading /proc/keys still took more than a second in a VM with
2 vCPUs, and nobody else can allocate or look up a key during that time.

Share one limit between all searches done under the same key_serial_lock
section. Once it is used up, only keys linked directly to the thread,
process or session keyring are still recognised as possessed. The others
are listed only if the reader may view them without possession.

With this change the same read takes less than 10 ms.

Fixes: 06ec7be557a1 ("[PATCH] keys: restrict contents of /proc/keys to Viewable keys")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..91e793f4c 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -44,7 +44,8 @@ static int __init key_proc_init(void)
 {
 	struct proc_dir_entry *p;
 
-	p = proc_create_seq("keys", 0, NULL, &proc_keys_ops);
+	p = proc_create_seq_private("keys", 0, NULL, &proc_keys_ops,
+				    sizeof(unsigned int), NULL);
 	if (!p)
 		panic("Cannot create /proc/keys\n");
 
@@ -113,8 +114,10 @@ static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
 	__acquires(key_serial_lock)
 {
 	key_serial_t pos = *_pos;
+	unsigned int *nr_visited = p->private;
 	struct key *key;
 
+	*nr_visited = 0;
 	spin_lock(&key_serial_lock);
 
 	if (*_pos > INT_MAX)
@@ -154,6 +157,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 {
 	struct rb_node *_p = v;
 	struct key *key = rb_entry(_p, struct key, serial_node);
+	unsigned int *nr_visited = m->private;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -176,11 +180,14 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
+	 * - key_serial_lock is held over many keys, so they share one limit
 	 */
 	if (key->perm & KEY_POS_VIEW) {
+		ctx.nr_visited = *nr_visited;
 		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
 		rcu_read_unlock();
+		*nr_visited = ctx.nr_visited;
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
-- 
2.53.0

