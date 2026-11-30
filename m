Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028182;
	b=M+VSxmrfnIqjZErA/xo9//VgiG+V423VtnvUYPUz8tG289N9e9utFsEtALi5SLJnTFL2
	 udHt7LwtvW3U4HJdgusLeDDMY5woJBakOQAmEuyI+XtlTeLiq87CnXSBYIG5ekuNsJW2k
	 rIzuU52zz43hJCYQmEVEdcOnCGzjGkLS9Rn8sXTb5lQAXm2Am7DF+LQ1QnZN7317tjfHs
	 tgb+Lypnbh11NImGQJjTSLAqnSYNMHvJFMQNzWMjh6q5ZDNDKAuM/nT1GkGrpQktYClJR
	 Lrr1/xGLybsxS0bW6K49Th7zdb15L99WBDxjsFQKQzMDno6AtRTA9jowFwZG2jchNYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028182;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RY2V3SXvtOkbnOjjhJ5weVPOzQENRK7fQ2n2xVrQyPM=;
	b=DE54+wjFjJ5QCEVviGmDdPnIKsTMW6hgZ08hHTYt420CzoFJQEhF5gfs0b9zNzuDY6c8
	 N4C/ooifnih5SF2nPmHiiRUaLzK7qzMRc3mGnnio68PEs6Y2FmY9xDd5hZkWDzvA1cr2b
	 mvtKecZSp5ZzhqGXCjurG4xENNPqytlDrY84wXb/hHLw6SpTF5rMH2mekfyHgOBB/2Ti+
	 LvGSrkutNKWos8qGnNgxuNP5bqBwh7uACchk7+uusE77AjT5l7mlVnlGHhzDkVhT9MHUm
	 11c6tapwbbYGikDgGS6JwmIEhldH3HLj662IMqN9cc7yPJ6JD70KIWMWHUklJ6ZvbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936E8606A686;
	Mon, 30 Nov 2026 08:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936E8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 08744352ec9a11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3c501eeb-586c-4679-b39a-adea338919d1,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:3c501eeb-586c-4679-b39a-adea338919d1,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:1ff9c97a1f2e9946bdefe0b80fc07703,BulkI
	D:261130164256ZX9NQBTB,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 08744352ec9a11f19a56ed5b684f684d-20261130
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.227)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 611642406; Mon, 30 Nov 2026 16:42:53 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 03/14] KEYS: Add key_gc_flush() for draining RCU callbacks
Date: Mon, 30 Nov 2026 03:42:50 -0500
Message-ID: <20261130084250.215807-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129170543.2915157-4-jarkko@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org> <20261129170543.2915157-4-jarkko@kernel.org>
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

On Sun, Nov 29, 2026 at 07:05:32PM +0200, Jarkko Sakkinen wrote:
> +		while (cursor) {
> +			unsigned int refs;
> +
> +			key = rb_entry(cursor, struct key, serial_node);
> +			cursor = rb_next(cursor);
> +			refs = key_type_refs(key, type);
> +
> +			if (refs &&
> +			    !test_bit_acquire(KEY_FLAG_USER_ALIVE,
> +					      &key->flags)) {

Is calling key_type_refs() before checking KEY_FLAG_USER_ALIVE
intentional here?

key_gc_flush() only holds key_gc_lock and key_serial_lock during the
tree walk, so calling key_type_refs() first reads key->restrict_link
and key->restrict_link->keytype on live keyrings without keyring->sem.
That races with keyring_restrict(), which assigns keyring->restrict_link
plainly under keyring->sem.  It also races with keyring_alloc()'s error
path: key_alloc() has already published the keyring into
key_serial_tree with restrict_link set, and on failure keyring_alloc()
clears keyring->restrict_link to NULL without key_serial_lock before
calling key_put(), leaving the caller to free restrict_link.  A
concurrent key_gc_flush() that already saw the old pointer can then
dereference a freed or nulled restrict_link->keytype.

Checking KEY_FLAG_USER_ALIVE first skips live keys altogether:

	if (!test_bit_acquire(KEY_FLAG_USER_ALIVE, &key->flags)) {
		unsigned int refs = key_type_refs(key, type);

		if (refs) {
			...

Once the acquire check sees KEY_FLAG_USER_ALIVE clear, restrict_link
cannot change anymore: keyring_alloc()'s error path NULLs it before
key_put() runs clear_bit_unlock(), and keyring_restrict() always holds
a reference on the keyring while modifying it.

Thanks,
Guicai
