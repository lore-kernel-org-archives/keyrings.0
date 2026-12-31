Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687212;
	b=XkVsKz2m95ODkUE346++R3naRIwIY/saMHsLVztCmTIrMaVERSawmVGrQVDmjAij+s7t
	 169AN4+US+lDhskQq4yEt1kiZbs12WU0GjtxGo34Seoz8B9bOjBKZUuVb3yvSUDnW0flT
	 SD3a4+LZ2wopOjDsWJ8XCKT4KoCccaGb00cpBpNyC33p8/18mSgjt2l1sIRQo+okJu+6R
	 EkOgin16PgRc4w1Scail4/MjNsaLvTfkUjS2mkWuAo1VnG08bOZSdxzyCrnNqp8Lq+2xw
	 doC+gtWzwXnPMV5zmYx4tqs9sxPYi0ZkZjwsEzCbBTpkavEAH9s9r/NvFRlLQrj+6Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Pm5cBXFn4Gw9vEpKEwS9EpYp+1VYbM7oe1eW7UV+eBg=;
	b=Xir0/S7ypbqfr3ZX+ffPZhSHoFDGQo2kOcy6wZgTkF2ega3VjOYmBcazMHZsImFUcuYJ
	 bSYPEqvAmy36X1bhykny5rTaGozcSXrz0RFOn3DaC/hK7M0s/K0bDzt2cXHFv8HcQz8GK
	 hHm0eFgwIn9Ru7irLFS8HgJ0gNizJ3469R7hMaYEr/C0LdQBOhFYOscQXPOu69vDO2Ayd
	 n/X+8kk9qSEAA6OXW9CiD7XECENdrDOlcpDTYvQtKyrbuUK2r9D5vXwJQ77ucwS3d1vEq
	 Jb1PkKX4eiMBUJQbvhvSfrZa1z9XRI7QUgJGhFBKpKJlfjpB+auHKjwUbM13SF7pkBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeeZ3h7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CEC62606A31F;
	Thu, 31 Dec 2026 03:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeeZ3h7w
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2760D1F000DC;
	Thu, 31 Dec 2026 03:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687212;
	bh=Pm5cBXFn4Gw9vEpKEwS9EpYp+1VYbM7oe1eW7UV+eBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SeeZ3h7whFZij3FetlDbzd0HB889HaC/KJUnRZ46sFr5AglhgGXRJ6ZrFg+4wpAlz
	 QRrISVYJFpgWsC/tTqRD29fm60HvA3GgY+cl9CXauKcOiu0Myyk6INx7n2eqY+pRTz
	 C65ENtjAl0Un8kbJs3qDDGsPUjXGvPujnJDbWORH72d3Z8vjh8I8itP2eBEu6Nyyel
	 og9h0yLF38ZQF0jXNFHELAEdORxwSlwdcWJH9XzkQF/Rm0qJSeuy863GOnI9We6mvD
	 1UdGaNfremoqCT23yb6Ul09au0qwNTuEbiPRvGBozt92rbK1OeeZyIyt2Z4LGdITrC
	 nJ+xqx2E3W1BQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Morris <jmorris@namei.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KEYS: Drop key_serial_lock before proc_keys_show()
Date: Thu, 31 Dec 2026 05:19:59 +0200
Message-ID: <20261231031959.943157-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231031959.943157-1-jarkko@kernel.org>
References: <20261231031959.943157-1-jarkko@kernel.org>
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

proc_keys_show() calls search_cred_keyrings_rcu() under key_serial_lock
for keys with KEY_POS_VIEW. This blocks key_lookup() during the search.

Hold key_serial_lock around find_ge_key(). Keep the key alive under
RCU and resume at key->serial + 1 since GC can unlink serial_node.

Fixes: 927942aabbbe ("KEYS: Make /proc/keys check to see if a key is possessed before security check")
Cc: stable@vger.kernel.org
Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
Closes: https://lore.kernel.org/r/20261230131743.1916-3-ihopenre@gmail.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/proc.c | 67 +++++++++++++++-----------------------------
 1 file changed, 23 insertions(+), 44 deletions(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d0fe..171e6663d7b0 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -61,20 +61,6 @@ __initcall(key_proc_init);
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
-
 static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 {
 	struct user_namespace *user_ns = seq_user_ns(p);
@@ -109,51 +95,49 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 	}
 }
 
-static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
-	__acquires(key_serial_lock)
+/*
+ * Find the first key at or after *_pos.  The caller's RCU read lock keeps the
+ * key alive once key_serial_lock is dropped, but not its place in the tree, so
+ * serial_node must not be used.
+ */
+static struct key *proc_keys_find(struct seq_file *p, loff_t *_pos)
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
+
+	spin_lock(&key_serial_lock);
+	key = find_ge_key(p, *_pos);
+	spin_unlock(&key_serial_lock);
+
+	if (key)
+		*_pos = key->serial;
+	return key;
 }
 
-static inline key_serial_t key_node_serial(struct rb_node *n)
+static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
+	__acquires(RCU)
 {
-	struct key *key = rb_entry(n, struct key, serial_node);
-	return key->serial;
+	rcu_read_lock();
+	return proc_keys_find(p, _pos);
 }
 
 static void *proc_keys_next(struct seq_file *p, void *v, loff_t *_pos)
 {
-	struct rb_node *n;
-
-	n = key_serial_next(p, v);
-	if (n)
-		*_pos = key_node_serial(n);
-	else
-		(*_pos)++;
-	return n;
+	(*_pos)++;
+	return proc_keys_find(p, _pos);
 }
 
 static void proc_keys_stop(struct seq_file *p, void *v)
-	__releases(key_serial_lock)
+	__releases(RCU)
 {
-	spin_unlock(&key_serial_lock);
+	rcu_read_unlock();
 }
 
 static int proc_keys_show(struct seq_file *m, void *v)
 {
-	struct rb_node *_p = v;
-	struct key *key = rb_entry(_p, struct key, serial_node);
+	struct key *key = v;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -178,9 +162,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 	 * skip if the key does not indicate the possessor can view it
 	 */
 	if (key->perm & KEY_POS_VIEW) {
-		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
-		rcu_read_unlock();
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
@@ -194,8 +176,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	now = ktime_get_real_seconds();
 
-	rcu_read_lock();
-
 	/* come up with a suitable timeout value */
 	expiry = READ_ONCE(key->expiry);
 	if (expiry == TIME64_MAX) {
@@ -245,7 +225,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		key->type->describe(key, m);
 	seq_putc(m, '\n');
 
-	rcu_read_unlock();
 	return 0;
 }
 
-- 
2.47.3

