Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123349;
	b=HFdJi57DHjM4JCuV7SwYcz/1TwLylkjbL18YIlx5VtkrRLJt2Nc6ABVPpjiMOlTOsz/t
	 Wzb8S6qJLoj7XpigU9wiLNlVjj1mIqdUUTNobniDJdE+WPcE0PGKQHNtzFvqLoxYI2Y8k
	 Ux5XIJ7kSxNIMQpxKYde6Lt2IRcnF390kAhO5QB6lDVLsRhU09ep0UdZv36YRge8WBZFi
	 JcplorXn236jz5ZqUykeQXuZxke/nQQTM3QBuesKA9z7SrLmtf75hfbmZHkFHDnkDFw5u
	 XXNUdgOa3xU47a2G8ymN0UilgUiOJ9a2P91dFNmpksMltONbGMevqqoUoc6EDLkXnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
	b=tEoiWL7nns7DcCxTlKq4W+G/TDlwOsycscxWyuzHt0AekJ9LpVrhoyaVoi1oy9Ap/EGk
	 JeCtEtbDarFfqzfVE+hjKgw2qwmKwVzmkfrrMTntlJFWQRII/KqqHyqL8OLBJniLieqJT
	 gH6Z3nZ1fuC8D1GmW+2ILbVequGkkOKicj7ltTJcqVIXo37bzF2zymgeXGvqUsCtT45IY
	 HZTGMCQlekELhjEgNguONeEOfXxCNZmFNwLYzOoj3GNFHmmQrx0XmIMnglYZkEyUS7K/K
	 AmL0J2yk+h8kVlkM1KuUhYBrAKJSjLQZ/9cVlLmvhg04w5Q6WPQmp6CPeQuS2oNfjpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IykgPkn;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FE3606A31D
	for <keyrings@vger.kernel.org>; Sun, 13 Dec 2026 00:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IykgPkn
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1182765a91.3
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 16:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123348; x=1797728148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
        b=0IykgPkn6A/pfX4y3o7KCJ05/0ZGiVIyU5AsdUDn57YqcZ6y5NJq/37/wNK5j2ENrB
         BQm6uUs0XY0pAW0pv9hs+gquGwzP87e/Ez79Nm2AQeNEmmzKvgpxrch88CdQkh94/v+Y
         DAg5FesaVezbKGlqsMyzVpREvuzGqIa52Uee8bOAGtlPdNiV+uDCea2mBgTGd5pOZatU
         1aL4Y2Jhr5c6w2UBK76XAzVPPN/nLCGCmQIbHasLgAt004vkRX4NBTAi7z0dMNJEJ95k
         wxt7qa7OpKW2dYpeAnjIdyJbNIGfhtBMWQF9DJqQiK3M7OZgiMq144hT26tjYlojvpeZ
         6bSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123348; x=1797728148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
        b=fXB0YG7DpBSuDC0hk5P5rDam9lG2XqulIKYWUvyY5ax3VHvTo8hSKr7PENk/6ocwAv
         LKtIDtYnPV6vtyf4UPkaIzzomA13+PU9VaUF8JuEwWPTRSIT4IPc471+Gz/cI1GC31gM
         iTZq8ImjEGy2A/coXmmqw0K7rBmXabOr88qZVvMjjIvHUW6s/jHwc0v8iu2n9bzRGNkd
         fPeNOEBHTTc4GWJ6OXvQ1ejxl6kVilB64fnDInahE64+CktlUM4dUctSNsPS+pXhG5xK
         cwZ71pR8FIqrcEdR9CSkMF28v4Dv9nt1zTVZB9802oIWrvl1jGDUjAMviN/NJ+9UDpON
         Yrmw==
X-Forwarded-Encrypted: i=1; AL+hErEYbdK8dp3anOkHFhroeJPKlba9R1hYCCyYPvcrCloeR0EzVxRRSKlHgbNulJUVmpMpXBZ7mo2z7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9r3WGOg4zvWSvVw/Q6/cIQA5mV5Ar4e2fADMBwsxIsWwsWB2c
	qShphDl+967LXcQXtRAu0k03zPY6I6ud9F/F85XoLxwSxpwk3T7FyhqZ
X-Gm-Gg: AZFdTZcRc2qbsCFnFleqI05ORUSmF9rKvY7EZGHGoZtp3NVt4CZsRZPmbpi1tHAYmHP
	pkbPaliHZMvxXFKssI/4d29BTJhKZkoSa1zQf62zSssFTZCzlkQl6zQVsIKFPLU0d0+wJY6aFEl
	uWomnQ9LSXTbUYVW9ijiDzh9vwAyCnDpaGhaJ0LuTzfhL8qmDhCvZetuTXR+R/L1d6WL8Js1R2X
	gT5QLxIa14A38VgcnQB9ToHEwiMOi/ITeozOvO0r5bYGt3q7wKTkRcLrOtS34KLcKnusiSQ2Twn
	/SsOGqaJn1BwqPRhyfkY2x95aXvtsDY+TZfPg6nZeMtm0IFLhQ34IqJuaEC5sQjhdNgdI5ckmCH
	oA0zd7mvn7DoNJP0Dy3j9SPQRJT0/Vtcd71rvWMutwqFkvQp9IDrjEl4kX2I/w3/O5FM2PihZPL
	wQJcwYgZ3AeKUmrFHFkpuwv5RwTyViFQzvRnPO4Vgpb5+m0xW8T/n6WEg5qlP/XZdER31sL/VNo
	6FWIU32QsyBM+ekkLFt7YkfAm4dDLDXcupN4wJvVfVyWqpUUVZsyvF9MLGYsVqLyoMetAhXdNUW
	e2BnE3sMVAOX4Tc1mjOJ9aLhz9Z9Fx/WTMaPa4GjsOX4I60RdA==
X-Received: by 2002:a17:90b:2809:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b8e9fed126mr1479380a91.28.1797123347655;
        Sat, 12 Dec 2026 16:55:47 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm5672652a91.2.2026.12.12.16.55.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:55:47 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>
Cc: Chen Ridong <chenridong@huawei.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KEYS: don't stop at a shortcut when looking for nested keyrings
Date: Sun, 13 Dec 2026 08:55:34 +0800
Message-ID: <20261213005534.9426-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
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

search_nested_keyrings() goes through the slots of a keyring's root node to
find the keyrings linked there. If a slot holds a shortcut, it descends. When
it comes back up to the root, it assumes that it was below slot 0 and that
there is nothing left to look at, so it ignores the slots after the shortcut.
A nested keyring in one of them is missed, and so are the keys in it.

It takes about 17 links to keys whose index hashes are similar to get such a
shortcut. From then on KEYCTL_SEARCH does not find the key in the nested
keyring, and operations that need possession of it can fail with EACCES.

Keyrings are either in the root node itself or below its slot 0, and slot 0
is followed before this loop starts. Anything else that the root points to
holds no keyrings, so skip it.

The loop descends since commit 4a74da044ec9 ("security/keys: fix
slab-out-of-bounds in key_task_permission"), because it used to mistake a
shortcut for a key. Skipping the shortcut avoids that as well.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patch, the test and this text.

Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
linux-next no longer has this loop. Commit 75b037b3eb6d ("KEYS: Replace
assoc_array with rhashtable"), which is in the pull request for v7.5,
replaces it with a list walk that looks at every nested keyring. So this
patch is only for v7.4 and stable, and there is no upstream commit to
backport instead. If v7.4 is too late for it, I can send it to stable only.

Tested on v7.4-rc6 in QEMU. The test makes 200 keyrings, each with a nested
keyring, links 17 such keys to each and then searches for the key in the
nested one. In three runs the key was lost in 8, 3 and 13 of the 200
keyrings without the patch, and in none with it.

With randomly named keys I did not see the problem in 24000 searches, so I
don't expect many people to run into it. I can send the test to the
maintainers. I have not run the keyutils test suite.

 security/keys/keyring.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f563..7ed2016 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -785,9 +785,10 @@ ascend_to_node:
 		ptr = READ_ONCE(node->slots[slot]);
 
 		if (assoc_array_ptr_is_meta(ptr)) {
-			if (node->back_pointer ||
-			    assoc_array_ptr_is_shortcut(ptr))
+			if (node->back_pointer)
 				goto descend_to_node;
+			/* Only root slot 0 can lead to keyrings. */
+			continue;
 		}
 
 		if (!keyring_ptr_is_keyring(ptr))
-- 
2.56.1

