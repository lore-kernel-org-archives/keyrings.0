Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563017;
	b=evuOKMlAKw1zqg1BcvbT6k1EZaxUf1mLMCTGiic3W8UV1BPWOtq6McDO/0EyQ/lxfsLQ
	 /VBjYmsJz5+wWi0AxqsVbo0816D//Sdm8ppMvHGAz6JGUvsi87ZUaWgNf8rxhQ5XFiiQR
	 R6h8E9hLd/KiUDui7dd90m3baIf357d2LdAlOrFqkrv37LaQz9k/WbZhwcbnNnWF2A0Fa
	 h+FhPVFKTGe+H4tPdVywtRlUyLjRUX8S/FHnXuyYhZkLtK3fmvezjIE6MTs25s5kM4F8i
	 eASqMtfl+auMKTcLWteqy7X6y4slo4pjKzNMGcONL7o9cdewhDwyNjSEEKgKcK4lLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
	b=XWh6d+vDIOA3zzGL2M0j2ZTals0bYztGyiRM1w9ZvPGHJm9YPTLdvBOi8o+8zJZhjUaQ
	 mdW3dNgNwy1/2TuMioG4zYDPpTR2sgBLwOl6mmI27CJnTlc6Twk2rBGgRyBla03BIM0Wx
	 2VsrxX/PS9AXc710xFJg14HUNV4LxeTIp54PxsWdY3QH+gNcfGdGs+fJLj5NJpP18/pMV
	 bKvgv3/rR0R3Ia+WTgTnsD2R5rIJw1RUz2kJFAOvJHWlCxsTa2anS+qr7VJEssrfnJ+lK
	 tYi09ZPUz86Y7X4Mns4jiPj7KpOlax+odxlMLCzVLDDQLObv74AWynr0y59fLnol8vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F7E606A683
	for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 16:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F7E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso12636664c88.0
        for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 08:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563016; x=1799167816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=dFLMh1Vl9BUcyoEk/1oxIZuvhkIk4+eumD/zwbnCQfgHm6VirVzcidIvGrhVSli3O9
         L2WyTwxlVgxYkgAZTpVSEgfzxGKjwqUgxfUye+JEajgHbiA0Shns492W1cIh+DrMBOLA
         B4Lug/+nXNS7cIgjogvD2XZ6fUDODhoGsdWT3JpZyHOn20dHT1Y3f7qMjxBTFJeAFAqX
         hoM+757OmbBaHnhtuiz8ntgKMBAleE9yzNcwm3l18Fdougw3LsKSsrAWR590j1RCXD0w
         LHGSu0zS0Vk5TqE8bty4LICvEAFa5FBeKXlbIEXiuB85i/Yc7bxb5Z28IcLlol/PkcNP
         ztyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563016; x=1799167816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=ZfykgQfBnQcEZLpVv8jpnTp8Xq0weCKzLFqDKW6Vc6hGvZZn1C2SEb0HYdk7Mdng7J
         3VSPOAb0aOWfYBlqIlSwdkyeFaSbxPpNddIKrLOn4MEowMpN7rgznD18f0fG9ems/EzL
         /uda5a2YUnNJNBerpqetUrNAJ/AkDi8Z7Fx310LsdE8i68CBv6kLpmiVv00Vdj0DZWee
         DkUlqFEra4B7Yq6oPLIryWEiZOMu7WVg0uYlBCeW5yy0UEclNtGek/sgbYAEa+8xClHd
         L6QnMWOFeB7aVd8NpEn2wGaq1OXv4QL+vVCpiYiLbD1K9YohoLNsXJ67wllPiVOdNVgw
         sqKw==
X-Forwarded-Encrypted: i=1; AL+hErHFW8BV9chhKCo2ZM02UaBxhNNuaGGg/eqHafwgW3shsBDK42/EtTWvLaaHcF1AduRMvcOOl+rLmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7/zN2zPfWTCgyat/JakF7mZR4JxpN4ywvw8WJVVPGwj1Ubsmd
	SVV6DjTDGnbPybqXFZecu3TNpssciWRUzxtzIvR+ya3dO1PEQtzwUO7a
X-Gm-Gg: AZFdTZcTjw7EIqAziOH6KS5vZAWYuU1GvfDXrZlJekxwWSmZo6vAOZAKEhs5qEhmWTG
	NbAK2jdhM+Q0ujOBoWLYnDmgH0RgMI6Xj+yl/4J89sZ6worD6juuiQ3F/zNAy+9aO/L5yNqstD+
	ZD3yG9uK12cWavglecQgjvHUCqy104bK2Wk7KfSru2t8KAXNhQn/wSPiGF3g2leyrEXafqR2BJs
	yCLPSFwizHv6JVgV5Ncs8UFQJEOhsUelW1I6Gzn/JnQTLrfDJ2nBBBP8usZLYRDB3lSQnBFvV6L
	qWblzCAp8ODX0TerwskjOJLOoPlzyLj0rQhQ07dOJACDQesn858vaNvSYk3TyAvShNbN/Q8EzvE
	aRa/mnq1Is+4gSPyODv0p2HxjiP+zaRs3himtDSBmNKM8+KE56Gqd+W+8GQ0kwHRPsetYv9uPhP
	dEavkr4nKzNamb+TG33BiHqCkpt41LsiithAz7Lg/kdQcvrx1KQrUfGyObiktC2ZU04+uJutPAm
	FbrcNafzUGjRherncjqgDBviYst1YbTM0fz/QzmzWvP6gcVNNipehXp43DGSMoP1uc7N9p+yWTH
	pnmNXjCXquu3SVNFe4e2j99hajexlTmWOa6KGumpLM4bp+tjuIHiaToNMlnps3X63DmTKkItRT6
	pYsUW9ROmk5XXMIp5kRIeofaVJ24CrK8NzCbFQNomQoJgRbtY1RW4vPs9VqjkBWoE6uK+SkyF9f
	Xazktn
X-Received: by 2002:a05:7022:b18b:10b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1c9b8753fb9mr22972052c88.28.1798563016320;
        Tue, 29 Dec 2026 08:50:16 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm92518313c88.1.2026.12.29.08.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:50:15 -0800 (PST)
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
Subject: [PATCH] KEYS: bound the number of keyrings visited by a nested search
Date: Tue, 29 Dec 2026 23:49:16 +0700
Message-ID: <20261229164916.46379-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

search_keyring_tree() limits the depth of a nested search, but not the
number of keyrings it visits. A keyring that is linked from several parents
is searched again through each path, so the amount of work can grow
exponentially with the depth. The whole search runs under rcu_read_lock()
and does not check for signals.

An unprivileged user can stay within the default key quota and still make a
single system call search for tens of seconds. In a VM with 2 vCPUs this
took about 25 s and triggered an RCU stall on 7.4.0+ (ec4bfec84). On
6.12.123 it took about 73 s and also triggered a soft lockup. The task did
not react to SIGKILL and another task bound to the same CPU did not run
until the search ended.

Count the visited keyrings and fail the search with -ELOOP after 2^18. A
search that reaches every keyring through one path only needs that many
distinct keyrings to hit the limit, which is far above the default quota
for non-root users.

With the limit the same call returns -ELOOP in less than 10 ms. Finding a
key in deeply nested and in 150 sibling keyrings, searching for a missing
key and refusing a cycle give the same results as before.

The problem was found with the help of Claude (claude-opus-5-6), an AI
assistant, which also wrote the fix, the tests and this description. A
reproducer is available to the maintainers on request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/internal.h |  1 +
 security/keys/keyring.c  | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b8070..6009eb9df 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -134,6 +134,7 @@ struct keyring_search_context {
 
 	/* Internal stuff */
 	int			skipped_ret;
+	unsigned int		nr_visited;
 	bool			possessed;
 	key_ref_t		result;
 	time64_t		now;
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae..092280854 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -31,6 +31,12 @@
  */
 #define KEYRING_SEARCH_MAX_DEPTH 6
 
+/*
+ * A keyring can be reached through many paths, so the depth limit alone does
+ * not bound the search.  Bound the number of keyrings visited as well.
+ */
+#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
+
 /*
  * Keyrings are inserted at the head of @list, other keys at the tail, so
  * recursive search can stop at the first non-keyring.
@@ -638,6 +644,11 @@ static int search_keyring_tree(struct key *keyring,
 			      (1 << KEY_FLAG_REVOKED)))
 		return 0;
 
+	if (++ctx->nr_visited > KEYRING_SEARCH_MAX_VISITS) {
+		ctx->result = ERR_PTR(-ELOOP);
+		return -ELOOP;
+	}
+
 	if (search_keyring(keyring, ctx))
 		goto found;
 
@@ -717,6 +728,7 @@ static bool search_nested_keyrings(struct key *keyring,
 	}
 
 	ctx->skipped_ret = 0;
+	ctx->nr_visited = 0;
 
 	if (search_keyring_tree(keyring, ctx, 0) <= 0) {
 		kleave(" = false");

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

