Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988487;
	b=JVpk1pgK7kIDaoeriukP8IefbdkdClEOLOiKAB7b7br2ENfRmGmOYdznb7QX3xhz1rDf
	 +8OXl8jC3AcMxuWalc1lmsfZfir24yIRXZ+c1gvOSaAuAgp5gi5RRamAV1s7X06ysa+1k
	 AAGtjdkZeDLixcBYrIO9cOfy26Wd/7j+jQjC9x4kYEITkPFa3bZO1D++O97tRQgUDGx34
	 Ci+dCyJZ4MRAseyjA5div2m6CZ+5NFsm7+qUaMmiVeMEQvFeiKvhD6ighgUbgmdrI/8/H
	 prtnKYzJjdV/N1toHsogpU/v9MJrBUU2yOn+R5mS8g+TpMtzm0vPJgpF3R1k3trsYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vs5jWDjbRRRyQiZ/s3VFUtDGBzkYtf4RgVtWzzc0W0M=;
	b=QANVbRIGFeVUloWIaQvlDpUDiDsO1EulnmeRRakt0NFkAy4a9AZfzTgTV6YE6J/Ho01v
	 GWoDmCl438wBqMVugUP571zcrLyM4vjGy3NbJy8YWgpG7PDV0F1cUFGbsNxJhIjc40blG
	 IG2x0b171/nTJyI+n1zmxFqM+gywFwTgmD8n6mWLhaKpG3C0uEiStXzFm9lH+GSdUTD8o
	 rNQIZ9LpvdviQQedTnNaOD4biuHhDlL+v6xO2kR6FqrHfkW7NlZNv7aaYSUxYQaLOgqYP
	 dhTwmtIYcy32DGpeQsXDVOBjBQzwnmkmlWl+i7fGt1wJ+WvhdI7tOduqVj34w06q/Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCSrh6Je;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B52C2606A329;
	Sun, 29 Nov 2026 21:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCSrh6Je
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A7CDF1F000C1;
	Sun, 29 Nov 2026 21:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795988487;
	bh=Vs5jWDjbRRRyQiZ/s3VFUtDGBzkYtf4RgVtWzzc0W0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HCSrh6JePLONwCWacXvIxSsHDfocuQVUu8zTog7OD+R4WqliFukz14oQ8CficYR98
	 Yr4jzEoyPN/tNNNSXHJAzKxlMJQeM3ejyaVf7JTLS6uOW9kNS7ox1dIleyeSLmp2IF
	 pWP+ZBF77F28ATwEWmnQffcKdvla8YASjuGe8faaWhlXONyqUUpkc35i9dV8LGDGKH
	 56UmdMM59vkdujBXS6/GKuTE2pdI9dSn5UMoor5qkIqzWZiM4m/uU5y5k3NOhfC8rV
	 AcdTNlsg+Ntz1N6TYucmIHgQ2gat0dsOs+q1Flf22QF5MIulUJnU9VUMYcoSdEfR2i
	 yqBiHz7k/Zz3A==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	James Morris <jmorris@namei.org>,
	Jann Horn <jannh@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paul Moore <paul@paul-moore.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KEYS: Reject keyring creation with overridden credentials
Date: Sun, 29 Nov 2026 23:41:14 +0200
Message-ID: <20261129214115.3043489-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129214115.3043489-1-jarkko@kernel.org>
References: <20261129214115.3043489-1-jarkko@kernel.org>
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

Creating a thread, process, or session keyring in lookup_user_key()
installs new task credentials via commit_creds(), which triggers a
BUG_ON() when the task runs with overridden credentials.

Reject KEY_LOOKUP_CREATE with -EPERM when credentials are overridden.

Cc: stable@vger.kernel.org # v5.10+
Fixes: 3b11a1decef0 ("CRED: Differentiate objective and effective subjective credentials on a task")
Suggested-by: Jann Horn <jannh@google.com>
Closes: https://lore.kernel.org/keyrings/CAG48ez0XjVSR=M--UBauTm8sJuc+ZbhKzaPa3a6wrSVHyoKevw@mail.gmail.com/
Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
Link: https://lore.kernel.org/r/20261127121433.2400766-2-jarkko@kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/security/keys/core.rst | 3 ++-
 security/keys/process_keys.c         | 6 +++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
index e3a215e55f81..a60b2f725a0b 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -168,7 +168,8 @@ The key service provides a number of features besides keys:
      If a process attempts to access its session keyring when it doesn't have
      one, the default user session keyring for its current UID is returned
      without being installed into its credentials.  If creation is requested,
-     an anonymous session keyring is installed.
+     an anonymous session keyring is installed, failing with -EPERM if
+     credentials are overridden.
 
   *  Each user has two quotas against which the keys they own are tracked. One
      limits the total number of keys and keyrings, the other limits the total
diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
index cdf03b8124d0..c878a5f8d47c 100644
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -633,7 +633,8 @@ void key_register_fs_verity_keyring(struct key *keyring)
  * to a key or the best found key was a negative key; -EKEYREVOKED or
  * -EKEYEXPIRED if the best found key was revoked or expired; -EACCES if the
  * found key doesn't grant the requested permit or the LSM denied access to it;
- * or -ENOMEM if a special keyring couldn't be created.
+ * -ENOMEM if a special keyring couldn't be created; or -EPERM if KEY_LOOKUP_CREATE
+ * is requested while credentials are overridden.
  *
  * In the case of a successful return, the possession attribute is set on the
  * returned key reference.
@@ -652,6 +653,9 @@ key_ref_t lookup_user_key(key_serial_t id, unsigned long lflags,
 	key_ref_t key_ref, skey_ref;
 	int ret;
 
+	if ((lflags & KEY_LOOKUP_CREATE) && current_cred() != current_real_cred())
+		return ERR_PTR(-EPERM);
+
 try_again:
 	ctx.cred = get_current_cred();
 	key_ref = ERR_PTR(-ENOKEY);
-- 
2.47.3

