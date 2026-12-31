Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687205;
	b=LcfyJ6greLxYgS549NCqRZ4JASwTnf3P/Vhyoq/NE31w/KGITvp+X+NgaQKSPDmpGzzy
	 R1B4z/KMn7JF2SRwQVwWI/vqrdL/sC+Re4PlF/igeRskEGGncuGLWSRW1gHD1OAx06e4c
	 ygmYWD9FgwqpMCSOjBNDgrxVJnA9dGmE9Qt+ehuBGJpGmzU2h6oRL8PSQOD9o5/Rfpvwe
	 HmyGOAp0h6SAWQYRlY0lj/sqHp7OMnfZaLjR6JdEZMlCNSDzVYL5prhAr4KzAgs5banwR
	 itxxc0jSM/V7cwAN+Mh2krE1EpYVlDB35bJvoe1wesd6fyHV/sRZZwn2Ij4Ox7LAMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qgAuO+CDUGCKO5kZoXHCrS8YaDehJLl4iBd5tQPZxA8=;
	b=HnfVbV+igR+69ejBlcjPkDE3Ax+bPVAsT7L6MwmDNQAULTsqw9Ludq4LUHd9WPDxS+rX
	 Lcb6hAjs4CuLaWOV7OpYQ/qhxq8rW2Htgqh9SHABd2c1h/FLvzcCIEq4d0xb0V6pThRl4
	 2Ahv4eFuieVhjJhcfh4d3BAnIdhbqOHl98BYG3TTY63DbJszvaiX3oxOlFfAYMyGI0qHG
	 wO41NGCM0AG8wUI6V6J8EJV8OJnuLvgU7spljcbQh1uHgbjTAynM0b0IvK/MzeeqKhmIX
	 0ZSdA962ev1Za0lEhSM2WlbE9CCw1L4wZqKbdL7b+HeBjlz5Ql3K2FUvEIDXar9AhKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNLMfOp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 63676606A31F;
	Thu, 31 Dec 2026 03:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNLMfOp5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 75E9D1F000DA;
	Thu, 31 Dec 2026 03:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687205;
	bh=qgAuO+CDUGCKO5kZoXHCrS8YaDehJLl4iBd5tQPZxA8=;
	h=From:To:Cc:Subject:Date;
	b=XNLMfOp5rOYFLbPDZtZKl8GLty2sCRnrKvrM8MquThKfI3UoTSEqLKv5U5Y7EXOY6
	 3JAJ0RkVb/zcY5CmUXHGEbnIUyD2Da0uVXQiT5nxjUrACzoUSsfesCchVVB860V4+u
	 eZUadGjpLlStn28b11fgUGK1ILg3sNC1Don6/sqSV9eJ1Qnhy9G65lONsUwaRdjrYX
	 P8SbyepDPJSTn6heB64mOSQ/O1QI+2DWTCZekheW9T1rwkxAxpw0L1e/6jCoRYjuqS
	 VagnG3/Tu6usrxfx2mw5yVFPlO6C72GKWUaFwTahKFviERExBJQSOpHFtQI83a66dd
	 tnmXydVRbWg2w==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Morris <jmorris@namei.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: [PATCH 0/2] KEYS: Cache subtree visits
Date: Thu, 31 Dec 2026 05:19:57 +0200
Message-ID: <20261231031959.943157-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Thanks to Lee Seong Hyeon for pointing out that repeated searches of
shared keyrings can stall a CPU and keep key_serial_lock held for too
long in /proc/keys [1].

My concern with the proposed limit is that a search can return -ELOOP
before reaching a matching key, and /proc/keys can omit keys visible
through KEY_POS_VIEW.

This series instead caches unsuccessful subtree visits by keyring and
depth and holds key_serial_lock only around find_ge_key() in /proc/keys.

[1] https://lore.kernel.org/r/20261230131743.1916-1-ihopenre@gmail.com

Cc: keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>

Jarkko Sakkinen (2):
  KEYS: Cache repeated searches by keyring and depth
  KEYS: Drop key_serial_lock before proc_keys_show()

 security/keys/keyring.c      | 86 ++++++++++++++++++++++++++++++++----
 security/keys/proc.c         | 67 ++++++++++------------------
 security/keys/process_keys.c | 14 ++++--
 3 files changed, 111 insertions(+), 56 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
--
2.47.3

