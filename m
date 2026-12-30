Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648300;
	b=bEtuIZkpt69DP1It8ozLqUiGvKpgjtR9Ri4+wJcs8u/92SkQAykXBpZBna3F70kpYNAQ
	 IJ01sUdQ8oEhlqKlkBwjmGq7boQkPnLtvjAZhmhXxI+lr2NEfT1fC+xOXRJ31bxTvBsnp
	 ShPnTNLrXndSz35d0aeJGqPNqasUrscVCtqSVX/EWFIlTapjM3FnUsS1xBlfKop5SZy1E
	 Zpn1gqURhNuNbU5QVBxC0QlLURrupwTaK90WMHOurUnus+MO3rbsc/GYYeiNevagRLawb
	 ORh4KWEk+Bcr3tcW4AZbClQkw6+xGiRv/G+PqLykjLwQ+VDpmecl4uvCXwzi8MCyC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
	b=j0u1ExAVRhl1iX4P9g1dTdZDhOsEJRIB4bawcVK590XbXeZdY7VaCB94gshqPgYdkUwL
	 ocV21OtKqIYqWN3c8OwaAu1ExAjQJqA0UM6gg5fPy7XP+NC9N85x7qpIdUFD9YzR7i49v
	 hGie0v3Sjl7+xRj8HCkE+w61+vfDtt7oKTIRZdnWNG/zGRTOIesWFOqhc0R6aH1BdUzAW
	 Tu1fWznraULB08EjfEeE867GFgHjcUK3PK5Agqq4Rr1Rmlu/yZkjfYJToMzRRFJK6U404
	 FOPIk15AcIi10mDKVggpdzRItf0xW54rrvB73Iv3inmDTnW5YZsOa6ZpvZuN9xWpI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA5E606A683
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 16:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA5E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so3191738b3a.1
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 08:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648299; x=1799253099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=MQnZlMFpJBbF3IQEj7VksOdcAoOTY2PXeAhJB0eibvCgW1nB7Me5GD9sDqizbpnXPe
         +ozPbyVcrRM7u2vJwgQAmASgcNEuqDQXeh4TPMcRfkD84JZO5lf15qQAcU/02/9sAcP1
         kUqyuaa1IX74CH5yhddlqwnIpWSWnuZbDNtffWL6MWzSeR3V5HodU1tCedqM0kEviWTD
         Ae1ffugl/vWnbIv8b7o+mvXtf+8cKFgGJOfgQKbaydKMAIYhOuZcvMuhkOIDuGQHzGZO
         GxSTPDZcllL7AfDwse3Q3iyiR8w/fUGdHHcKE3R7hB7jBX5NfNTxVxcdjwiUJQhi8l6A
         IUZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648299; x=1799253099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=exJ+B5IKRvA36eqU+Ba5tRQkAHcDBWWImZIuwIr/HZ4zQgd3U7TVwdXQBVWMh/FWJQ
         /SrOV4q/qiAnr6ce1f8l5RWpf55rEv+XkwD3eVfKe+/4R9c5vTDCUWl4WdyHaVAfDU3R
         5E9LMFIsaQI96aWXMP/a+zNLkwVlPKpFZ4AqAWnyUg5tuGjLJn/FoqOgv0bWgilnpXGH
         eMjM3X4yljnVIvo7v0e0WPoCFZm/Oph1Dv5Q5TBmPm2mFRSHqTlim7Nux1ojg93+hfZd
         5ojHvNR6gqlnFolodYmOtDZ/FBzcp0xy48Bn6AGOrXKJGUu9+ApN/qiUoW7jEZM1WupS
         y+qQ==
X-Forwarded-Encrypted: i=1; AL+hErGVnIDsUd1kY0wU6jqiZJERuZ8ZNplkbYPGzYd++aJgIcmmHVKaohNWFcR7bEanFTAhBXTEA2RmXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGN6Ekhbs9aO71vMAIjMwA0mFRkUInm3I4vvhSqvXCmBwUULFz
	NRhq9qjRAbkx1L1JwZEaC7X3oaOVt5udKwQPwtVQQgHwdLuTTPpLky1eZgHcoA==
X-Gm-Gg: AZFdTZfM2KRXaWOHhA12B7FWpGjF3lCz6X0z/b3acPhUswkQPkes6Ztw9U9pndG9jPS
	k0mIRt3MvpcrCuGYw7ZGLX9YLAMwwZvipIXtPSyyN4iuHLgfEuey8phC/uynFXfVcDkqGIDbCIt
	2xnGZoRc3ORV3iOtwfBEraXcHcqZj7/m8xrNS7GeB4rutMVfit+nb+nTW8MaJbnIHP02DNFAmjF
	zcs4f3TLtdqknh25qm75rb03hupPCC87RzdMblWN208P5ojQm+lFch8BIq4rY7iIZfxg9XKdQ2r
	Rlni/NW7baKu0TjNYhCHIewZbeKWAsoa0rLYuJtamdKHArEZ6wCmpZLUHtLV5aBZpeTdn2t4ulR
	GjzIvQpNfCd9vB4VqXU8MYdptJPjg5HYVwyitbFEf/rtNH+/nye3k9bKsmOL0qJ07swv4Mo+9zZ
	uLxS8+HiuUZLTyFtLkvyWfo6l17T/86TV6WlUyJZ1fpuX1j2+c3SbHT2Tm1C+3yTce95F2qsU+S
	TCUOPOLVxWHRiUBZgs7g+OB7HuR9blm+ZNLqu430xGOS1eRtVPn39tEEa0Epr4iLi8DTkBPzrM/
	Y4pJXII2ovC7f2nzghrwsTNTMfWhxb3DHEkiMEx6LCrz+e+ONk3EsbSsJ6FvEoZKphBCoimwt0v
	z9GtyTPl8epRqAiAqWNeBcVyhFAFHOd7Gdj7SFrWXe1QZvOSY+B3QnW5attTO1Bnp+kKMw0L5Yp
	pH+zU=
X-Received: by 2002:a17:90b:5605:b0:3bc:de5:f92e with SMTP id 98e67ed59e1d1-3bc0de5fa38mr15654566a91.15.1798648299187;
        Wed, 30 Dec 2026 08:31:39 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:38 -0800 (PST)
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
Subject: [PATCH v3 2/2] KEYS: do not hold key_serial_lock while listing /proc/keys
Date: Wed, 30 Dec 2026 23:31:02 +0700
Message-ID: <20261230163102.1899-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230163102.1899-1-ihopenre@gmail.com>
References: <20261230163102.1899-1-ihopenre@gmail.com>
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

With 130 such keys and a large tree of nested keyrings, one read of
/proc/keys took about 3 s in a VM with 2 vCPUs. An add_key() call by
another user was blocked for all of that time. Limiting the work of each
search is not enough, because the number of keys adds up.

Take a reference to the current key instead, and hold key_serial_lock only
to find the next one. Reschedule between keys and stop if the reader has
been killed. In the same test, the longest add_key() call now takes 21 ms.

Without the lock, the type of a key can be unregistered while the key is
being shown. The garbage collector clears key->perm first and waits for an
RCU grace period before it changes key->type, so do the permission check
and the output in one RCU read-side critical section.

The usage count in the output does not include the new reference. Keys
that have no references left and only wait for the garbage collector are no
longer listed.

Fixes: 927942aabbbe ("KEYS: Make /proc/keys check to see if a key is possessed before security check")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 77 +++++++++++++++++---------------------------
 1 file changed, 30 insertions(+), 47 deletions(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..376a3230d 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -61,26 +61,20 @@ __initcall(key_proc_init);
  * Implement "/proc/keys" to provide a list of the keys on the system that
  * grant View permission to the caller.
  */
-static struct rb_node *key_serial_next(struct seq_file *p, struct rb_node *n)
-{
-	struct user_namespace *user_ns = seq_user_ns(p);
-
-	n = rb_next(n);
-	while (n) {
-		struct key *key = rb_entry(n, struct key, serial_node);
-		if (kuid_has_mapping(user_ns, key->uid))
-			break;
-		n = rb_next(n);
-	}
-	return n;
-}
 
+/*
+ * Find the first key at or after @id that the reader's user namespace can see
+ * and take a reference to it, so that key_serial_lock can be dropped.
+ */
 static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 {
 	struct user_namespace *user_ns = seq_user_ns(p);
-	struct rb_node *n = key_serial_tree.rb_node;
 	struct key *minkey = NULL;
+	struct rb_node *n;
 
+	guard(spinlock)(&key_serial_lock);
+
+	n = key_serial_tree.rb_node;
 	while (n) {
 		struct key *key = rb_entry(n, struct key, serial_node);
 		if (id < key->serial) {
@@ -100,7 +94,9 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 		return NULL;
 
 	for (;;) {
-		if (kuid_has_mapping(user_ns, minkey->uid))
+		/* Skip keys that are awaiting the gc. */
+		if (kuid_has_mapping(user_ns, minkey->uid) &&
+		    refcount_inc_not_zero(&minkey->usage))
 			return minkey;
 		n = rb_next(&minkey->serial_node);
 		if (!n)
@@ -110,50 +106,37 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 }
 
 static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
-	__acquires(key_serial_lock)
 {
-	key_serial_t pos = *_pos;
 	struct key *key;
 
-	spin_lock(&key_serial_lock);
-
 	if (*_pos > INT_MAX)
 		return NULL;
-	key = find_ge_key(p, pos);
-	if (!key)
-		return NULL;
-	*_pos = key->serial;
-	return &key->serial_node;
-}
-
-static inline key_serial_t key_node_serial(struct rb_node *n)
-{
-	struct key *key = rb_entry(n, struct key, serial_node);
-	return key->serial;
+	key = find_ge_key(p, *_pos);
+	if (key)
+		*_pos = key->serial;
+	return key;
 }
 
 static void *proc_keys_next(struct seq_file *p, void *v, loff_t *_pos)
 {
-	struct rb_node *n;
+	struct key *key = v;
 
-	n = key_serial_next(p, v);
-	if (n)
-		*_pos = key_node_serial(n);
-	else
-		(*_pos)++;
-	return n;
+	*_pos = (loff_t)key->serial + 1;
+	key_put(key);
+	cond_resched();
+	if (fatal_signal_pending(current))
+		return NULL;
+	return proc_keys_start(p, _pos);
 }
 
 static void proc_keys_stop(struct seq_file *p, void *v)
-	__releases(key_serial_lock)
 {
-	spin_unlock(&key_serial_lock);
+	key_put(v);
 }
 
 static int proc_keys_show(struct seq_file *m, void *v)
 {
-	struct rb_node *_p = v;
-	struct key *key = rb_entry(_p, struct key, serial_node);
+	struct key *key = v;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -172,15 +155,18 @@ static int proc_keys_show(struct seq_file *m, void *v)
 					   KEYRING_SEARCH_RECURSE),
 	};
 
+	/* If the key type is being unregistered, the gc clears key->perm and
+	 * then waits for RCU readers before it changes key->type.
+	 */
+	guard(rcu)();
+
 	key_ref = make_key_ref(key, 0);
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
 	 */
 	if (key->perm & KEY_POS_VIEW) {
-		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
-		rcu_read_unlock();
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
@@ -194,8 +180,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	now = ktime_get_real_seconds();
 
-	rcu_read_lock();
-
 	/* come up with a suitable timeout value */
 	expiry = READ_ONCE(key->expiry);
 	if (expiry == TIME64_MAX) {
@@ -232,7 +216,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		   showflag(flags, 'U', KEY_FLAG_USER_CONSTRUCT),
 		   state < 0 ? 'N' : '-',
 		   showflag(flags, 'i', KEY_FLAG_INVALIDATED),
-		   refcount_read(&key->usage),
+		   refcount_read(&key->usage) - 1, /* not counting ours */
 		   xbuf,
 		   key->perm,
 		   from_kuid_munged(seq_user_ns(m), key->uid),
@@ -245,7 +229,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		key->type->describe(key, m);
 	seq_putc(m, '\n');
 
-	rcu_read_unlock();
 	return 0;
 }
 
-- 
2.53.0

