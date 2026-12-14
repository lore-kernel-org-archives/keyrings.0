Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219669;
	b=A1JMGA3+sMCaME1GP7rdFqyq81VdFxHcewcko+6GnOOolsB2dwRP0hAUwGnkBgbcJtkz
	 eplKohfXdT9d6H1bH99x7Sn4gz8mfzzPzOWi181bfORUo2EIGRpHj2eYaWgCUmehhfSr9
	 IYpB2bWJaw6hDH204CSNvL2WdD6zyRRfqCGdW+VZ0jsze7zK/b+TOQAt85cw7bnCuiC8o
	 HVITNveDuMhrEh1175jWza0x4F+aZ8QXGkfA8xtraG+8wEsxDEFJt9CXl2Zl4lqrUMx+o
	 rkLPEiAHwC5p6oyNxwI2IbkotyHnDxgWCMoKM5UraMYNXnv+o4zSLKYCQNnoAUy0kJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
	b=kQ6Rq4pDGBNENN2AjReD98gZjPDcP7URpC3z9lR1umnbYgGx9uTV7dukmJmdfGy1VpRb
	 A1dFN+pE0EVhye/f4Ul+kyuqU6yhqp0/7i9sOkznIgd7Rc/ulw0FzibD8I/PgK9bkwACO
	 WM8Kmv0MalpidhnChoOjfeFtXed8c5TZusbMdd74Lg25AKKG9IybeIx0H7x7RSR3lxZiR
	 iEg0HL5+qvEmyqrVl1DsL9SCxDWFH2cnE/RXbUW8YOzIZ26mWiEXLC5qQhjvC6TAXAzyC
	 rWkS8406PIvza90dcWzWghtfFOT9d051sgHp3WMHy4kq3nhPYQD+nxI3frj/8+rARNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2C4bkaU;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C4A606A327
	for <keyrings@vger.kernel.org>; Mon, 14 Dec 2026 03:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C4A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2C4bkaU
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0621eec70so27051105ad.2
        for <keyrings@vger.kernel.org>; Sun, 13 Dec 2026 19:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219668; x=1797824468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
        b=H2C4bkaU+vFXLi1A5vT5K50sFWzoxC5DsRu/92zMiWFCyYUdR4YYoQtDq48epOBNyh
         0qSbDPcJKg1btxpaBIesibdWUz8UebMXz1izd1kSuo1WlOdSJPdCpp2DSYuDgr9aGMon
         Ry12MwLj/JOL67AWpUeWRaP1I44YVusXrW2GKplkBGdBNNmsNccCQXeycHCEdUFu64iP
         zuYeVx40thXd1CghEZ5stMG2lY219e+tKiYtBVpaE+9k2KVCCWozUrWqPqR1u8ERH0GA
         phOcEh8AeOHZJirUSFvtGHulTAhHK0hslI0SQ/Q+kNDk+HHym4cEXhY6VI7sneTPWTJh
         hYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219668; x=1797824468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
        b=wPY4fGtx1pok/dIqyXWw1KTfIMZ5yBkSqOl4G7SSiYJ6+GGTqFyv8HDIn8nTuwfY9T
         yLVtvVJ/tlOOnhRui9WGZQq16wP69BwxJP6f1alT/d7ue2nspIxoByieoXEtZdN71mfh
         hCQG1rLOeyDJbgxBEg2hFOC/mBtc11fOQRhOjelGrFmupvHL00cD1XkKUkIipIkihShh
         wGrQ631WfMAt8UR7f5qFyT2JtTl9hYp+rgAkDFyT3ITl6dxh+QWTXQudNDtElpT9JETT
         Xhxz8Q8+GG2vua2mYW3mmqwY4fJI+LQ1gr1Ttx11kkQmF5SfAJ3wv+dnk5ZNo6DJfxOk
         axag==
X-Forwarded-Encrypted: i=1; AL+hErG1vIJGWHlyv7qA55w2gNIXcBCy8uuNnTWjc/q58/sVyyKo/QgTOmXikoX63tlIAnGymy5Fm5n0ww==@vger.kernel.org
X-Gm-Message-State: APuU4Z93mupCmshphtfQrD21/RKSza/TFLBnntxUvF3aO0yqLr4bTWtZ
	fe9IvsbYvOc4Il+giAjKgXiz1SVzNM7B+7eXqwFNcZxvrWzs8wcaK3kv
X-Gm-Gg: AZFdTZdefD94kAGEaS/TqNzP76+gYCu/GzeRvA9u4EyPZaugohJeS5cgl77PfvCu3fz
	ZIKJGbTZT3P0e+R8UKQifzAyRNlCiNGkB3BVdHWB5Q8EXZLjNkF+aI3YAvdJ6f8IJB77BUGPWar
	T+DIhJUeTy7V+SxNdNuVzXts0W74Qtg+OXQs1x7zrD1SZbtnjUNGmuPehUlWsvHePpmBuzRfqah
	Hu4d+7s7GhqshyKZE5BsVNQv90LvgrccUy27oR4EmOPeTpAj+31dFuciOyTxbfkY/wB7uBwiIE+
	Y5VEZH0RZZC9eBt8s4gHFgpDxZzm0KUwFjjsicdieivWVXqKD+P6U8P5bWC76Uso06yjYDlYPf/
	X+CCcX2mUOyJwBpV+ZXg137JUFd6HpeAaOgq+/vZZ1hZQujA5MCcWmiMLLPfUuFys1onuSp5RGd
	psKZm1QsyEeFXoIlN2nqI7mabv3TLKUzCBeUcL3nMK2sqIYOmYcomOh+eevpGyRasoAGXE688dC
	WA1Gv6PYvsIwhaERbWTJpKQUz+TQej1sNAyLWKjC8tjrXAVYNxFNRjxaVUb9xd2gc0iQSOEl5GK
	zVzBfn68P/3Kch1POvdEsrsCk/T2+1+jXVfNjzjWD4a2twAoT7o=
X-Received: by 2002:a17:902:f607:b0:2ef:f2b9:d1ea with SMTP id d9443c01a7336-2f49f558e0fmr43727475ad.39.1797219667672;
        Sun, 13 Dec 2026 19:41:07 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:20d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71ef2sm27994105ad.55.2026.12.13.19.41.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 19:41:07 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] KEYS: don't stop at a shortcut when looking for nested keyrings
Date: Mon, 14 Dec 2026 11:40:52 +0800
Message-ID: <20261214034052.28465-1-dingf3ng@gmail.com>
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

search_nested_keyrings() scans the slots of a keyring's root node for
nested keyrings. When a slot holds a shortcut, it descends into it. On the
way back up to the root it assumes that it came from slot 0 and that
nothing is left to scan, so it ignores the slots after the shortcut. Nested
keyrings in those slots are missed, and so are their keys.

About 17 links to keys with similar index hashes are enough to create such
a shortcut. KEYCTL_SEARCH then does not find the keys in a missed keyring,
and operations that need possession of them can fail with EACCES.

Keyrings are either in the root node itself or below its slot 0, which is
followed before the scan starts. Skip any other shortcut or node that the
root points to.

Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v2: Reworded the commit message and dropped its last two paragraphs, as Jarkko
asked. No change to the code.
v1: https://lore.kernel.org/all/20261213005534.9426-1-dingf3ng@gmail.com/

This is for v7.4 and stable only. Commit 75b037b3eb6d ("KEYS: Replace
assoc_array with rhashtable") in linux-next removes this loop.

Tested on v7.4-rc6 in QEMU with 200 keyrings that each hold a nested keyring
and 17 such links. In three runs the search missed the key in 8, 3 and 13 of
the 200 keyrings without the patch, and in none with it.

Our verification tool and the AI coding assistant Claude helped to find this.
Claude was also used to write the patch, the test and this text.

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

