Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029612;
	b=Z6XJapG5pcVsOq1QsvsIdNo9q5TR0QXd+J48rLxpWKiFl36C6CMJ4VnaodT9UYEgSGNU
	 4k7WougYuwugxBvx6Y9bxWfibDQbX96fMkDB81b2BKSXKTAPjGqPfFhVpgjGgwtUgV9jP
	 /NWT3sRwBew1l15O4ucXyZtAP/gE/r2i4VCi2Ncht/K14hq9LPczBONPRYY8qGiUH7pxf
	 ISpfJPOQ2IeMTHGRy4jPWV89VChDPkvecVl/AoIjfgGBbxw8xqLv8FyWqeYzcwNmVCUkZ
	 prtWfbFEkbQFoehG532X/WWIxG/CjZBg84Y4ZnvZydHglSFZbA61zla3kNgduCDRE2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029612;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZrTIf+/WoYg/T+plxtp1wwKzi3w9s4RGzTT2Hm+AVz4=;
	b=D03fZRTmDZo463FAs01VnoHncBh5pBSFJagGCCds82eoAp2d7NkuMCfxJHUt4XI9knqR
	 buEBCWXhD4QOhvv6ferD9MhOk8W+tNeluBt9f3i8VXB5UdvvvZKjEDnIdNjaKagUEh5di
	 781QEBMtWVjGCY2AMhp97MaW4H7U019ULZvZqnywW7RziJtdsqFbyC8W87BMYIBM7NQxK
	 Pl8CwAV7bv5w0XFfTsXhC2WbN5hhkOKTqW8EeXVglrWM16vMuQbtfCofsKUm3qG768RDZ
	 N9RQkaaqnEyrRAs2ckT42TU4fTpvgcoO/HajksH96pVnFMMYOkzOVyRZzLeEpRVAT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4D9606A31C;
	Mon, 30 Nov 2026 09:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4D9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5bc6caaeec9d11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1f696195-13f9-4687-bac0-100d7f3105a8,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:1f696195-13f9-4687-bac0-100d7f3105a8,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:69f951b14d81dd024f49c7c28db8d49e,BulkI
	D:2611301706440NVATOG4,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5bc6caaeec9d11f19a56ed5b684f684d-20261130
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.227)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 105249247; Mon, 30 Nov 2026 17:06:41 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 14/14] KEYS: Remove key_type_dead
Date: Mon, 30 Nov 2026 04:06:39 -0500
Message-ID: <20261130090639.219371-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129170543.2915157-15-jarkko@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org> <20261129170543.2915157-15-jarkko@kernel.org>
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

On Sun, Nov 29, 2026 at 07:05:43PM +0200, Jarkko Sakkinen wrote:
>  void unregister_key_type(struct key_type *ktype)
>  {
>  	down_write(&key_types_sem);
> +	WARN_ON_ONCE(atomic_read(&ktype->nr_keys));
>  	list_del_init(&ktype->link);
> -	downgrade_write(&key_types_sem);
> -	key_gc_keytype(ktype);
>  	pr_notice("Key type %s unregistered\n", ktype->name);
> -	up_read(&key_types_sem);
> +	up_write(&key_types_sem);
>  }

I think there is a narrow window where this WARN_ON_ONCE() fires
spuriously when key_gc_unused_keys() from patch 13/14 races with
unregister_key_type():

		rcu_read_lock();
		...
		module_put(owner);
		atomic_dec_return_release(&type->nr_keys);
		atomic_dec_return_release(&type->gc_pending);
		rcu_read_unlock();

try_stop_module() proceeds once module_put(owner) drops the refcount
to zero, and delete_module() then calls mod->exit() ->
unregister_key_type() before free_module() gets to its
synchronize_rcu().  rcu_read_lock() keeps struct key_type mapped, but
it does not stop rmmod from reaching the WARN_ON_ONCE() check before
the nr_keys decrement runs.

Swapping the two would close this window but open another:
key_gc_flush()'s unlocked fast path keys off nr_keys, so a decrement
landing before module_put() would let a concurrent flush return early
while the module refcount is still held, and an rmmod right after it
would get -EWOULDBLOCK.  Waiting out the RCU read side only in the
slow case should be enough:

	if (atomic_read_acquire(&ktype->nr_keys))
		synchronize_rcu();

before taking key_types_sem and checking
WARN_ON_ONCE(atomic_read(&ktype->nr_keys)).

Thanks,
Guicai
